class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :name, null: false
      t.string :service_name
      t.string :path, null: false
      t.string :config_path, null: false
      t.integer :log_max_size_bytes, null: false, default: 10.megabytes

      t.timestamps
    end

    add_index :projects, :path, unique: true
  end
end
