class AddFuriganaToFeatures < ActiveRecord::Migration[8.1]
  def change
    add_column :features, :furigana, :string, null: false
  end
end
