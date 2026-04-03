class Tag < ApplicationRecord
  belongs_to :user
  has_many :taggings, dependent: :destroy
  has_many :snippets, through: :taggings

  before_validation :normalize_name

  validates :name, presence: true, uniqueness: { scope: :user_id }

  scope :alphabetical, -> { order(:name) }

  private
    # Normalize tags so matching stays case-insensitive and predictable.
    def normalize_name
      self.name = name.to_s.strip.downcase
    end
end
