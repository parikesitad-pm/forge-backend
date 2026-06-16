class CreateTasks < ActiveRecord::Migration[8.0]
  def change
    create_table :tasks do |t|
      t.string :title, null: false
      t.text :description

      t.references :project, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.integer :status, default: 0
      t.integer :position, default: 0

      t.timestamps
    end
  end
end
