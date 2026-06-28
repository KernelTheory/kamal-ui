class Project < ApplicationRecord
  has_many :command_runs, dependent: :destroy

  validates :name, :path, :config_path, presence: true
  validates :path, uniqueness: true
  validates :log_max_size_bytes, numericality: { greater_than_or_equal_to: 1.megabyte, less_than_or_equal_to: 1.gigabyte }

  before_validation :normalize_path

  def running_command
    command_runs.find_by(status: %w[queued running])
  end

  def deploy_locked?
    running_command.present?
  end

  private

  def normalize_path
    self.path = File.expand_path(path) if path.present?
    self.config_path = File.expand_path(config_path) if config_path.present?
  end
end
