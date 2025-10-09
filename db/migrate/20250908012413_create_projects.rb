class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects do |t|
      t.string :title
      t.integer :position
      t.string :summary
      t.text :body

      t.timestamps
    end
  end
end
