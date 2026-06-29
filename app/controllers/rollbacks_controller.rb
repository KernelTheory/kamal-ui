class RollbacksController < ApplicationController
  def index
    @project = Project.find(params[:project_id])
    @projects = Project.order(:name)
    @selected_path = params[:selected_path].presence || @project.path
    @candidates = Kamal::RollbackCandidateLoader.new(@project).candidates
  end

  def create
    project = Project.find(params[:project_id])
    attrs = rollback_params

    unless confirmation_matches?(attrs[:confirmation], project.name)
      redirect_to project_rollbacks_path(project), alert: "Type the project name to confirm rollback."
      return
    end

    command = Kamal::CommandBuilder.new(project).build("rollback", version: attrs[:version])
    command_run = project.command_runs.create!(
      action_name: "rollback",
      command: command,
      browser_session_id: session.id.to_s,
      browser_ip: request.remote_ip
    )

    RunKamalCommandJob.perform_later(command_run)
    redirect_to project_path(project), notice: "Started rollback."
  rescue ArgumentError, ActionController::ParameterMissing => error
    redirect_to project_rollbacks_path(project), alert: error.message
  end

  private

  def rollback_params
    params.require(:rollback).permit(:version, :confirmation)
  end

  def confirmation_matches?(confirmation, project_name)
    ActiveSupport::SecurityUtils.secure_compare(confirmation.to_s, project_name.to_s)
  rescue ArgumentError
    false
  end
end
