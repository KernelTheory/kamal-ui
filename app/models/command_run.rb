class CommandRun < ApplicationRecord
  PRIMARY_ACTIONS = %w[deploy redeploy setup].freeze
  ACTIONS = (PRIMARY_ACTIONS + %w[rollback]).freeze
  STATUSES = %w[queued running succeeded failed canceled].freeze

  belongs_to :project

  serialize :command, coder: JSON

  validates :action_name, inclusion: { in: ACTIONS }
  validates :status, inclusion: { in: STATUSES }
  validates :command, presence: true

  scope :active, -> { where(status: %w[queued running]) }
  scope :newest_first, -> { order(created_at: :desc, id: :desc) }

  def elapsed_seconds
    return unless started_at

    ((completed_at || Time.current) - started_at).round
  end

  def generated_command
    Array(command).join(" ")
  end

  def status_label
    case status
    when "queued", "running"
      "In progress"
    else
      status.titleize
    end
  end

  def status_tone
    case status
    when "queued", "running"
      "in-progress"
    when "succeeded"
      "succeeded"
    when "failed", "canceled"
      "failed"
    else
      "neutral"
    end
  end
end
