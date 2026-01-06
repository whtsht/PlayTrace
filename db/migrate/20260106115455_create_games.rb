class CreateGames < ActiveRecord::Migration[8.1]
  def change
    create_table :games do |t|
      t.string :title
      t.string :url
      t.text :description
      t.integer :playtime
      t.text :diary
      t.integer :status

      t.timestamps
    end
  end
end
