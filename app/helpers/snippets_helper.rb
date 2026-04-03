module SnippetsHelper
  # Render a reusable custom checkbox shell so snippet forms share the same checked state UI.
  def custom_checkbox(form:, field:, checked: nil, checked_value: "1", unchecked_value: "0", box_classes: nil, &block)
    checkbox_options = { class: "peer sr-only" }
    checkbox_options[:checked] = checked unless checked.nil?

    label_classes = box_classes || "flex cursor-pointer items-center gap-3 rounded-xl border border-stone-200 bg-white px-4 py-2.5 text-sm text-stone-700 shadow-sm shadow-stone-900/5 dark:border-white/10 dark:bg-white/5 dark:text-stone-300"

    content_tag(:label, class: label_classes) do
      safe_join(
        [
          form.check_box(field, checkbox_options, checked_value, unchecked_value),
          content_tag(:span, nil, class: "flex h-4 w-4 items-center justify-center rounded border border-stone-300 bg-white peer-checked:hidden dark:border-white/20 dark:bg-stone-900"),
          content_tag(:span, class: "hidden h-4 w-4 items-center justify-center rounded border border-sky-200 bg-sky-200 text-stone-950 peer-checked:flex dark:border-white/30 dark:bg-white dark:text-stone-950") do
            app_icon(:check, classes: "h-3 w-3")
          end,
          capture(&block)
        ]
      )
    end
  end

  # Keep language labels readable without storing presentation text in the database.
  def snippet_language_label(snippet)
    snippet.language.to_s.tr("_", " ").titleize
  end

  # Render Markdown through Kramdown and sanitize the resulting HTML.
  def render_markdown_preview(content)
    # Use the default Kramdown parser so preview works without extra parser gems.
    html = Kramdown::Document.new(content.to_s).to_html
    sanitize(html, tags: %w[h1 h2 h3 h4 p a ul ol li strong em code pre blockquote hr], attributes: %w[href title target rel class])
  end

  # Sanitize HTML snippets before rendering them inside the preview frame.
  def render_html_preview(content)
    sanitize(content.to_s, tags: %w[div span p br h1 h2 h3 h4 h5 h6 ul ol li strong em code pre blockquote table thead tbody tr th td a img section article header footer main], attributes: %w[class href src alt title target rel])
  end
end
