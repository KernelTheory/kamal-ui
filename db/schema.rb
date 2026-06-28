# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_06_28_000200) do
  create_table "command_runs", force: :cascade do |t|
    t.string "action_name", null: false
    t.string "browser_ip"
    t.string "browser_session_id"
    t.text "command", null: false
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.integer "exit_status"
    t.string "output_log_path"
    t.integer "pid"
    t.integer "project_id", null: false
    t.datetime "started_at"
    t.string "status", default: "queued", null: false
    t.datetime "updated_at", null: false
    t.index ["project_id", "status"], name: "index_command_runs_on_project_id_and_status"
    t.index ["project_id"], name: "index_command_runs_on_project_id"
  end

  create_table "projects", force: :cascade do |t|
    t.string "config_path", null: false
    t.datetime "created_at", null: false
    t.integer "log_max_size_bytes", default: 10485760, null: false
    t.string "name", null: false
    t.string "path", null: false
    t.string "service_name"
    t.datetime "updated_at", null: false
    t.index ["path"], name: "index_projects_on_path", unique: true
  end

  add_foreign_key "command_runs", "projects"
end
