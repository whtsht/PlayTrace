class ConvertGameStatusesToPlayed < ActiveRecord::Migration[8.1]
  def up
    # 2: replay_someday, 3: replay_soon
    execute "UPDATE games SET status = 1 WHERE status IN (2, 3)"
  end

  def down
    # Cannot strictly revert as we don't know which were which,
    # but we can leave them as played (1).
  end
end
