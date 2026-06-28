class DashboardController < ApplicationController
  def show
    @projects = Project.order(:name)
    @project = @projects.first
    @command_runs = CommandRun.includes(:project).newest_first.limit(20)
    @selected_path = params[:selected_path].presence || Rails.root.to_s
  end
end
