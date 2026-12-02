class CreateStickers < ActiveRecord::Migration[8.1]
  def change
    create_table :stickers do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.text :body
      t.integer :stickerable_id
      t.string :stickerable_type
      
      t.timestamps
    end
  end
end
