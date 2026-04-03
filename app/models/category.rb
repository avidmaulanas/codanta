class Category < ApplicationRecord
  belongs_to :user
  has_many :snippets, dependent: :nullify

  before_validation :normalize_name
  before_validation :assign_slug

  validates :name, presence: true, uniqueness: { scope: :user_id }
  validates :slug, presence: true, uniqueness: { scope: :user_id }

  private
    # Normalize the stored value so filters and labels stay consistent.
    def normalize_name
      self.name = name.to_s.squish
    end

    # Keep a stable, URL-friendly identifier for category navigation.
    def assign_slug
      self.slug = name.to_s.parameterize if name.present?
    end
end
