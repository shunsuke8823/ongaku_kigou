class CreateSymbolCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :symbol_categories do |t|
      t.references :musical_symbol, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end

    add_index :symbol_categories, [ :musical_symbol_id, :category_id ], unique: true
  end
end
