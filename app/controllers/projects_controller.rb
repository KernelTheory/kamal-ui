class ProjectsController < ApplicationController
  ACTIVITY_PAGE_SIZE = 5
  ACTIVITY_MAX_LIMIT = 50

  def create
    config = Kamal::ConfigLoader.new(project_params[:path]).load
    project = Project.find_or_initialize_by(path: config.path)
    project.assign_attributes(
      name: config.name,
      service_name: config.service_name,
      config_path: config.config_path,
      log_max_size_bytes: log_max_size_bytes
    )
    project.save!

    redirect_to project_path(project), notice: "Project loaded."
  rescue ArgumentError, ActiveRecord::RecordInvalid => error
    redirect_to root_path, alert: error.message
  end

  def show
    @project = Project.find(params[:id])
    @projects = Project.order(:name)
    @prerequisites = Kamal::PrerequisiteChecker.new(@project).check
    @activity_limit = activity_limit
    @command_runs = @project.command_runs.newest_first.limit(@activity_limit)
    @has_more_activity = @activity_limit < ACTIVITY_MAX_LIMIT && @project.command_runs.offset(@activity_limit).exists?
    @containers = auto_refresh_containers? ? Kamal::ContainerInspector.new(@project).containers : []
    @selected_path = params[:selected_path].presence || @project.path
  end

  private

  def project_params
    params.require(:project).permit(:path, :log_max_size_mb)
  end

  def log_max_size_bytes
    return Project.column_defaults["log_max_size_bytes"] if project_params[:log_max_size_mb].blank?

    project_params[:log_max_size_mb].to_i.megabytes
  end

  def auto_refresh_containers?
    latest_run = @project.command_runs.newest_first.first
    latest_run&.status == "succeeded"
  end

  def activity_limit
    requested = params[:activity_limit].to_i
    requested = ACTIVITY_PAGE_SIZE if requested < ACTIVITY_PAGE_SIZE
    [ requested, ACTIVITY_MAX_LIMIT ].min
  end
end
