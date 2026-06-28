class CreateCommandRuns < ActiveRecord::Migration[8.1]
  def change
    create_table :command_runs do |t|
      t.references :project, null: false, foreign_key: true
      t.string :action_name, null: false
      t.string :status, null: false, default: "queued"
      t.text :command, null: false
      t.string :output_log_path
      t.integer :pid
      t.integer :exit_status
      t.datetime :started_at
      t.datetime :completed_at
      t.string :browser_session_id
      t.string :browser_ip

      t.timestamps
    end

    add_index :command_runs, [ :project_id, :status ]
  end
end
