class Tagging < ApplicationRecord
  belongs_to :snippet
  belongs_to :tag

  validates :tag_id, uniqueness: { scope: :snippet_id }
end
