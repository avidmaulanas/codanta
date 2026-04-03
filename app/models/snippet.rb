class Snippet < ApplicationRecord
  LANGUAGES = %w[
    bash css dockerfile erb haml html javascript json markdown plaintext ruby
    sql text typescript xml yaml
  ].freeze

  belongs_to :user
  belongs_to :category, optional: true
  has_many :taggings, dependent: :destroy
  has_many :tags, through: :taggings

  attr_writer :tag_names

  before_validation :normalize_language
  after_save :sync_tags

  validates :title, presence: true, length: { maximum: 120 }
  validates :content, presence: true
  validates :language, presence: true

  scope :recent_first, -> { order(updated_at: :desc) }
  scope :favorites_only, -> { where(favorite: true) }
  scope :for_category, ->(category_id) { where(category_id: category_id) if category_id.present? }
  scope :for_language, ->(language) { where(language: language) if language.present? }
  scope :search_query, lambda { |query|
    next if query.blank?

    pattern = "%#{sanitize_sql_like(query.strip)}%"
    where(
      "snippets.title LIKE :pattern OR snippets.description LIKE :pattern OR snippets.content LIKE :pattern",
      pattern:
    )
  }

  def tag_names
    @tag_names || tags.alphabetical.pluck(:name).join(", ")
  end

  def markdown?
    language == "markdown"
  end

  def html?
    language == "html"
  end

  private
    # Store languages in a small curated set to keep filters reliable.
    def normalize_language
      normalized = language.to_s.strip.downcase.presence || "text"
      self.language = LANGUAGES.include?(normalized) ? normalized : "text"
    end

    # Create and attach tags after the snippet is persisted.
    def sync_tags
      names = tag_names.to_s.split(",").map { |value| value.strip.downcase }.reject(&:blank?).uniq
      self.tags = names.map { |value| user.tags.find_or_create_by!(name: value) }
    end
end
