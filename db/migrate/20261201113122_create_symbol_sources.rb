class CreateSymbolSources < ActiveRecord::Migration[8.1]
  def change
    create_table :symbol_sources do |t|
      t.references :musical_symbol, null: false, foreign_key: true
      t.references :source, null: false, foreign_key: true
      t.integer :page

      t.timestamps
    end

    add_index :symbol_sources, [ :musical_symbol_id, :source_id ], unique: true
  end
end
