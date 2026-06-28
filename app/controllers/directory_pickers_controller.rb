class DirectoryPickersController < ApplicationController
  def create
    selected_path = NativeDirectoryPicker.pick

    if selected_path.present?
      redirect_to destination_path(selected_path: selected_path)
    else
      redirect_to destination_path, alert: "No directory selected."
    end
  end

  private

  def destination_path(selected_path: nil)
    options = selected_path ? { selected_path: selected_path } : {}

    if params[:project_id].present?
      project_path(params[:project_id], options)
    else
      root_path(options)
    end
  end
end
