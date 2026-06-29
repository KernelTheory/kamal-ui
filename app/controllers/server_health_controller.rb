class ServerHealthController < ApplicationController
  def show
    @project = Project.find(params[:project_id])
    @projects = Project.order(:name)
    @selected_path = params[:selected_path].presence || @project.path
    @samples = Kamal::ServerHealthSampler.history(@project)

    respond_to do |format|
      format.html
      format.json { render json: @samples.map { |sample| sample.to_h.merge(tone: sample.tone) } }
    end
  end

  def refresh
    project = Project.find(params[:project_id])
    SampleServerHealthJob.perform_later(project)

    redirect_to project_server_health_path(project), notice: "Server health refresh queued."
  end
end
