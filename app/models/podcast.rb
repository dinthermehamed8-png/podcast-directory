class Podcast < ApplicationRecord
  validates :title, presence: true, uniqueness: true
  validates :category, presence: true
  validates :host, presence: true
  validates :description, presence: true

  validates :episode_count, numericality: { only_integer: true, greater_than: 0 }
  validates :average_duration, numericality: { only_integer: true, greater_than: 0 }

  validates :category, inclusion: {
    in: ["Technology", "Comedy", "True Crime", "Business", "Education"]
  }
end
