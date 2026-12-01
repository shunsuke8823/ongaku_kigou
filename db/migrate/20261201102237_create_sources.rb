class CreateSources < ActiveRecord::Migration[8.1]
  def change
    create_table :sources do |t|
      t.string :title, null: false
      t.string :author, null: false
      t.string :publisher, null: false

      t.timestamps
    end

    add_index :sources, [ :title, :author, :publisher ], unique: true
  end
end
