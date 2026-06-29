class CommandsController < ApplicationController
  def show
    @project = Project.find(params[:project_id])
    @command_run = @project.command_runs.find(params[:id])
    @projects = Project.order(:name)
    @selected_path = params[:selected_path].presence || @project.path
    @log_output = Kamal::CommandLogReader.new(@command_run).full
  end

  def redirect_to_project
    command_run = CommandRun.find(params[:id])

    redirect_to project_command_path(command_run.project, command_run)
  end

  def create
    project = Project.find(params[:project_id])
    action_name = params.require(:command).permit(:action_name)[:action_name]

    if project.deploy_locked?
      redirect_to project_path(project), alert: "A command is already running for this project."
      return
    end

    command = Kamal::CommandBuilder.new(project).build(action_name)
    command_run = project.command_runs.create!(
      action_name: action_name,
      command: command,
      browser_session_id: session.id.to_s,
      browser_ip: request.remote_ip
    )

    RunKamalCommandJob.perform_later(command_run)
    redirect_to project_path(project), notice: "Started #{action_name}."
  rescue ArgumentError, ActionController::ParameterMissing => error
    redirect_to project_path(params[:project_id]), alert: error.message
  end

  def cancel
    command_run = CommandRun.find(params[:id])
    CancelKamalCommandJob.perform_later(command_run)

    redirect_to project_path(command_run.project), notice: "Cancel requested."
  end
end
