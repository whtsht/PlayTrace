class RemoveDiaryFromGames < ActiveRecord::Migration[8.1]
  def change
    remove_column :games, :diary, :text
  end
end
