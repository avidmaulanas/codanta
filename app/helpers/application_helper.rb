require "pagy/toolbox/helpers/series_nav"

module ApplicationHelper
  # Use Heroicons outline path data so icons stay visually consistent across the app shell.
  HEROICON_PATHS = {
    dashboard: "M3.75 3.75h6.75v6.75H3.75V3.75Zm9.75 0h6.75v6.75H13.5V3.75Zm-9.75 9.75h6.75v6.75H3.75V13.5Zm9.75 0h6.75v6.75H13.5V13.5Z",
    snippets: "M7.5 3.75h7.19a2.25 2.25 0 0 1 1.59.66l2.31 2.31a2.25 2.25 0 0 1 .66 1.59v8.19a2.25 2.25 0 0 1-2.25 2.25H7.5a2.25 2.25 0 0 1-2.25-2.25V6A2.25 2.25 0 0 1 7.5 3.75zm6 .75V7.5h3",
    favorites: "M11.48 3.499a.75.75 0 0 1 1.04 0l2.412 2.355 3.335.485a.75.75 0 0 1 .416 1.279l-2.413 2.352.57 3.321a.75.75 0 0 1-1.088.79L12 12.812l-2.982 1.568a.75.75 0 0 1-1.088-.79l.57-3.32-2.413-2.353a.75.75 0 0 1 .416-1.28l3.335-.484L11.48 3.5Z",
    categories: "M3.75 5.25A1.5 1.5 0 0 1 5.25 3.75h4.19a1.5 1.5 0 0 1 1.06.44l1.06 1.06a1.5 1.5 0 0 0 1.06.44h6.13a1.5 1.5 0 0 1 1.5 1.5v9.56a1.5 1.5 0 0 1-1.5 1.5H5.25a1.5 1.5 0 0 1-1.5-1.5V5.25Z",
    plus: "M12 4.5v15m7.5-7.5h-15",
    check: "m4.5 12.75 6 6 9-13.5",
    search: "m21 21-4.35-4.35M17.25 10.5a6.75 6.75 0 1 1-13.5 0 6.75 6.75 0 0 1 13.5 0Z",
    logout: "M15.75 9V5.25A2.25 2.25 0 0 0 13.5 3h-6A2.25 2.25 0 0 0 5.25 5.25v13.5A2.25 2.25 0 0 0 7.5 21h6a2.25 2.25 0 0 0 2.25-2.25V15m3 0 3-3m0 0-3-3m3 3H9",
    code: "m7.5 8.25-4.5 3.75 4.5 3.75m9-7.5 4.5 3.75-4.5 3.75M14.25 4.5l-4.5 15",
    user: "M17.982 18.725A7.488 7.488 0 0 0 12 15.75a7.488 7.488 0 0 0-5.982 2.975m11.964 0a9 9 0 1 0-11.964 0m11.964 0A8.966 8.966 0 0 1 12 21a8.966 8.966 0 0 1-5.982-2.275",
    chevron_right: "m9 5.25 6 6-6 6",
    sun: "M12 3v1.5m0 15V21m9-9h-1.5m-15 0H3m15.364 6.364-1.06-1.06M6.697 6.697 5.636 5.636m12.728 0-1.06 1.06M6.697 17.303l-1.06 1.06M15.75 12a3.75 3.75 0 1 1-7.5 0 3.75 3.75 0 0 1 7.5 0Z",
    moon: "M21 12.79A9 9 0 1 1 11.21 3c-.08.33-.12.67-.12 1.01a7.5 7.5 0 0 0 9.9 7.08Z"
  }.freeze

  # Return a consistent navigation style for the active route.
  def nav_link_classes(path)
    base = "flex items-center justify-between rounded-xl px-4 py-3 text-sm font-medium transition"
    active = current_page?(path) ? "bg-sky-200 text-stone-950 ring-1 ring-inset ring-sky-100" : "text-stone-600 hover:bg-sky-50 hover:text-sky-700 dark:text-stone-400 dark:hover:bg-white/5 dark:hover:text-white"
    "#{base} #{active}"
  end

  # Render a small inline SVG icon without adding a separate asset pipeline step.
  def app_icon(name, classes: "h-5 w-5")
    path = HEROICON_PATHS.fetch(name.to_sym)

    content_tag(:svg, xmlns: "http://www.w3.org/2000/svg", viewBox: "0 0 24 24", fill: "none", stroke: "currentColor", class: classes, "stroke-width": "1.5", "stroke-linecap": "round", "stroke-linejoin": "round", "aria-hidden": "true") do
      tag.path(d: path)
    end
  end

  # Format timestamps in a compact human-friendly way for cards and headers.
  def pretty_timestamp(value)
    value.strftime("%d %b %Y · %H:%M")
  end

  # Render the built-in Pagy series nav and let CSS handle the visual treatment.
  def pagy_stone_nav(pagy)
    pagy.pages > 1 ? pagy.series_nav.html_safe : nil
  end
end
