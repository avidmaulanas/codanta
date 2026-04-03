class LegalDocument
  Section = Struct.new(:heading, :paragraphs, :bullets, keyword_init: true)

  attr_reader :slug, :title, :kicker, :summary, :effective_on, :sections

  # Build immutable document objects from structured YAML so policy updates do
  # not require editing large templates.
  def initialize(slug:, title:, kicker:, summary:, effective_on:, sections:)
    @slug = slug
    @title = title
    @kicker = kicker
    @summary = summary
    @effective_on = Date.parse(effective_on.to_s)
    @sections = sections.map do |section|
      Section.new(
        heading: section.fetch("heading"),
        paragraphs: Array(section["paragraphs"]),
        bullets: Array(section["bullets"])
      )
    end
  end

  class << self
    def terms_of_service
      fetch(:terms_of_service)
    end

    def privacy_policy
      fetch(:privacy_policy)
    end

    private
      def fetch(slug)
        payload = documents.fetch(slug.to_s)
        new(slug: slug, **payload.symbolize_keys)
      end

      def documents
        # Allow Date values from the legal content file while keeping YAML loading explicit.
        @documents ||= YAML.safe_load(
          Rails.root.join("config/legal_documents.yml").read,
          permitted_classes: [ Date ],
          aliases: false
        )
      end
  end
end
