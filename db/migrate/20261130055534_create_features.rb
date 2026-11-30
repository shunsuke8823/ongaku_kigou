class CreateFeatures < ActiveRecord::Migration[8.1]
  def change
    create_table :features do |t|
      t.string :name, null: false, index: { unique: true }
      t.string :feature_image, null: false, index: { unique: true }
      t.integer :position, null: false, index: { unique: true }

      t.timestamps
    end
  end
end
