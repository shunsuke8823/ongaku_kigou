class AddFuriganaToCategories < ActiveRecord::Migration[8.1]
  def change
    add_column :categories, :furigana, :string, null: false
  end
end
