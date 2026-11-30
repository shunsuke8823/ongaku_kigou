class CreateSymbolFeatures < ActiveRecord::Migration[8.1]
  def change
    create_table :symbol_features do |t|
      t.references :musical_symbol, null: false, foreign_key: true
      t.references :feature, null: false, foreign_key: true

      t.timestamps
    end

    add_index :symbol_features, [ :musical_symbol_id, :feature_id ], unique: true
  end
end
