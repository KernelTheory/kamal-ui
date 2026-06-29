class LogsController < ApplicationController
  def show
    @project = Project.find(params[:project_id])
    @projects = Project.order(:name)
    @selected_path = params[:selected_path].presence || @project.path
    @log_filters = log_filter_params
    @entries = params[:logs].present? ? Kamal::LogStreamer.new(@project).capture(**@log_filters) : []

    render :index
  end

  def stream
    project = Project.find(params[:project_id])
    StreamContainerLogsJob.perform_later(project, **log_filter_params)

    redirect_to project_logs_path(project, logs: log_filter_params), notice: "Log stream queued."
  end

  def download
    project = Project.find(params[:project_id])
    buffer = params.require(:logs).permit(:buffer)[:buffer].to_s

    send_data Kamal::LogStreamer.redact(buffer),
      filename: "#{project.name.parameterize}-logs.txt",
      type: "text/plain"
  end

  private

  def log_filter_params
    permitted = params.fetch(:logs, ActionController::Parameters.new).permit(:source, :query, :level, :lines)
    {
      source: permitted[:source].presence || "all",
      query: permitted[:query].to_s,
      level: permitted[:level].presence || "all",
      lines: permitted[:lines].presence || 200
    }
  end
end
