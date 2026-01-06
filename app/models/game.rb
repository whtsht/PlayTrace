class Game < ApplicationRecord
  has_one_attached :image
  
  enum :status, { unplayed: 0, played: 1, replay_someday: 2, replay_soon: 3 }

  validates :title, presence: true
  validates :url, presence: true

  before_create :set_default_status

  scope :pickable_played, -> { 
   
  }

  def self.pick_unplayed
    Game.where(status: :unplayed).sample
  end

  def self.pick_played
    Game. where(status: :replay_soon)
      .or(where(status: :replay_someday).where('updated_at < ?', 1.year.ago))
      .sample
  end

  private

  def set_default_status
    self.status ||= :unplayed
  end
end
