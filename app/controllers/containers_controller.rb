class ContainersController < ApplicationController
  def index
    @project = Project.find(params[:project_id])
    @projects = Project.order(:name)
    @containers = Kamal::ContainerInspector.new(@project).containers
    @prerequisites = Kamal::PrerequisiteChecker.new(@project).check
    @command_runs = @project.command_runs.newest_first.limit(20)
    @selected_path = params[:selected_path].presence || @project.path

    render "projects/show"
  end
end
