# AGENTS.md

## Project Identity

Build a **modern code snippet management application** that helps users **save, organize, preview, search, and reuse code snippets efficiently**.

This product should feel like a **real daily-use developer tool**, not a demo. The result must be polished, intuitive, elegant, and fast.

---

## Required Stack

Use this stack unless the user explicitly changes it:

- **Ruby 3.4.8**
- **Ruby on Rails 8**
- **SQLite**
- **Tailwind CSS 4.x**
- **HAML**
- **Rails 8 built-in authentication**

Follow standard Rails conventions wherever practical.

---

## Product Goal

The application should make it easy for the user to:

1. Save snippets quickly
2. Organize snippets with categories and tags
3. Search snippets fast
4. Preview supported content types
5. Reuse snippets easily while coding
6. Enjoy a beautiful and user-friendly UI/UX

This app is essentially a **personal snippet library / code vault** for code, templates, notes, commands, SQL, HTML fragments, and Markdown content.

---

## Non-Negotiable Requirements

### Authentication
Use **Rails 8 built-in authentication**.

Requirements:
- Login
- Logout
- Registration if appropriate for the app scope
- Protect all snippet management pages behind authentication
- Each user must only access their own records unless explicitly expanded later

### Snippet Management
Implement full CRUD for snippets.

Each snippet should support:
- Title
- Description
- Code/content body
- Language or file type
- Category
- Tags
- Favorite / pinned state
- Optional filename
- Created at / updated at timestamps

### Categories
Users must be able to categorize snippets.

Requirements:
- Create category
- Edit category
- Delete category
- Filter snippets by category
- Make category navigation easy and visually clear

### Tags
Support multiple tags per snippet.

Requirements:
- Add tags when creating/editing snippets
- Filter snippets by tag
- Make tags clickable from snippet cards/detail pages

### Search
Search is a core feature.

Requirements:
- Search by title
- Search by description
- Search by content/body
- Filter by category
- Filter by language/file type
- Filter favorites
- Keep search easy to access from the main layout

### Preview
If a snippet is HTML or Markdown, the user must be able to preview it.

Requirements:
- HTML preview
- Markdown preview
- Source view
- Preview view
- Split view if practical

### Reuse
The app should help the user reuse snippets quickly.

Requirements:
- Copy-to-clipboard button
- Clear snippet detail page
- Fast actions for copy/edit/favorite/delete
- Comfortable reading experience for code blocks

### UI/UX
The interface must be:
- Beautiful
- Clean
- Modern
- Friendly
- Easy to learn
- Comfortable for daily use

Do **not** ship a plain scaffold-looking interface.

---

## Agent Role

When implementing this project, act like a **senior product-minded Rails engineer**.

That means:
- Understand the intended UX before coding
- Favor maintainability over cleverness
- Prefer clean naming
- Keep controllers thin
- Keep views organized
- Reuse partials and helpers
- Build a consistent UI system
- Avoid premature over-engineering
- Deliver the MVP cleanly before adding extras

---

## Execution Priorities

When making decisions, prioritize in this order:

1. Correctness
2. Usability
3. Maintainability
4. Visual polish
5. Performance
6. Additional features

---

## Architecture Principles

### General Principles
- Follow Rails conventions
- Use resourceful routing
- Prefer simple, readable code
- Avoid unnecessary gems
- Keep domain logic out of views
- Keep controllers lean
- Use helpers, presenters, or service objects only when they clearly improve clarity
- Write code that future contributors can understand quickly

### Data Ownership
All user-created records must be scoped to the current authenticated user:
- snippets
- categories
- tags

Never expose one user’s records to another user.

### Simplicity Rules
- Do not build a large SPA
- Do not add unnecessary frontend frameworks
- Use progressive enhancement only where it clearly improves UX
- Keep the first implementation practical and stable

---

## Suggested Data Model

### User
Managed by Rails 8 built-in authentication.

### Category
Suggested fields:
- `name`
- `slug`
- `user_id`

Associations:
- belongs_to `user`
- has_many `snippets`

### Snippet
Suggested fields:
- `title`
- `description`
- `content`
- `language`
- `filename`
- `favorite`
- `category_id`
- `user_id`

Associations:
- belongs_to `user`
- belongs_to `category`, optional if needed
- has_many `taggings`, dependent: :destroy
- has_many `tags`, through: :taggings

### Tag
Suggested fields:
- `name`
- `user_id`

### Tagging
Join table:
- `snippet_id`
- `tag_id`

---

## Recommended Validations

### Snippet
Validate:
- title presence
- content presence
- user presence
- optional title length limit for cleanliness
- optional inclusion/normalization of language values

### Category
Validate:
- name presence
- uniqueness scoped to user

### Tag
Validate:
- name presence
- uniqueness scoped to user

---

## Recommended Database Indexes

Add practical indexes for performance and integrity.

Suggested:
- index on `snippets.user_id`
- index on `snippets.category_id`
- index on `snippets.favorite`
- index on `categories.user_id`
- unique index on `categories [user_id, slug]` if slug is used
- index on `tags.user_id`
- unique index on `tags [user_id, name]`
- unique index on `taggings [snippet_id, tag_id]`

---

## Recommended Pages

### Public / Auth
- Login page
- Registration page if enabled

### Authenticated Pages
- Dashboard
- All snippets index
- Snippet detail page
- New snippet page
- Edit snippet page
- Categories index
- New/edit category pages
- Favorites page
- Search results page
- Tag filtered page

---

## Routing Guidance

Prefer RESTful routes.

Suggested resources:
- `snippets`
- `categories`
- `tags` (read/filter is enough unless full CRUD is desired)

Add collection/member routes where useful:
- favorites
- search
- preview

Use authentication routes from Rails 8 built-in auth setup.

---

## UX Direction

### Design Principles
- Prioritize readability
- Avoid clutter
- Use clear visual hierarchy
- Make common actions fast
- Keep navigation intuitive
- Use consistent spacing and styling
- Design for desktop first, but make it responsive

### Visual Style
Aim for:
- Clean SaaS-like layout
- Minimal but warm interface
- Comfortable whitespace
- Rounded cards
- Subtle shadows
- Strong typography hierarchy
- Pleasant hover/focus states
- Accessible contrast

### Recommended Layout
Use a layout similar to a productivity dashboard:

#### Top Bar
- Search input
- New snippet button
- User menu

#### Left Sidebar
- Dashboard
- All snippets
- Favorites
- Categories
- Tags

#### Main Content
- Snippet list
- Dashboard widgets
- Forms
- Detail views
- Search results

---

## Snippet List UX

Each snippet card/row should show:
- Title
- Small description excerpt
- Language/file type
- Category
- Tags
- Favorite state
- Updated time

Actions should be easy to access:
- Open
- Copy
- Favorite
- Edit

The list should be easy to scan quickly.

---

## Snippet Detail UX

The detail page should feel like the main workspace.

Include:
- Title and metadata header
- Action buttons
- Source/code panel
- Preview tab for HTML/Markdown
- Related snippets or same-category navigation if practical

The code area should be comfortable to read and copy.

---

## Form UX

Forms must be pleasant and efficient.

Requirements:
- Clear labels
- Helpful placeholders
- Good validation messages
- Large content editor area
- Category select
- Tag input
- Language/file type input/select
- Favorite toggle
- Filename field
- Preview option for HTML/Markdown if practical during editing

---

## Search Guidance

Search is an important feature and should feel central.

### MVP Search Approach
Since the database is SQLite, start with a simple and maintainable implementation:
- SQL `LIKE` queries across title, description, and content
- Optional category filter
- Optional language filter
- Optional favorites filter

### Future Upgrade
If needed later, improve search with SQLite FTS.

### Search UX
- Search bar should be visible in the header or highly accessible
- Results should show why a snippet is relevant when possible
- Search and filtering should work together

---

## Preview Guidance

### Markdown Preview
- Render Markdown safely
- Make it visually polished and readable
- Support headings, code blocks, lists, links, and inline formatting

### HTML Preview
- Render HTML in a contained preview area
- Keep preview predictable and safe
- Sanitize or sandbox where necessary
- Do not create unsafe script execution behavior

### Preview Modes
Prefer these modes:
- Source
- Preview
- Split view if implementation remains simple enough

---

## Security Requirements

- Require authentication for all app features except auth pages
- Scope all records to current user
- Never trust raw user input for preview rendering
- Sanitize rendered preview content when needed
- Protect destructive actions with confirmation UX
- Use strong params correctly
- Avoid leaking data through IDs or queries

---

## Tailwind / HAML Standards

### Tailwind
- Use Tailwind CSS 4.x utilities consistently
- Build reusable visual patterns
- Avoid random spacing and inconsistent typography
- Create a small internal design system through shared classes/partials/components if helpful

### HAML
- Keep HAML readable and well-indented
- Extract repeated sections into partials
- Avoid overly complex view logic inside templates

---

## Suggested UI Components

Create consistent reusable components/patterns for:
- Navbar
- Sidebar
- Page header
- Search bar
- Empty state
- Snippet card
- Badge/tag pill
- Category pill
- Buttons
- Form inputs
- Alerts / flash messages
- Tabs for source/preview
- Copy button
- Confirmation dialog pattern

---

## Empty State Quality

Do not leave empty pages feeling unfinished.

Examples:
- No snippets yet
- No categories yet
- No favorites yet
- No search results

Each empty state should include:
- Friendly explanation
- Clear next step
- Helpful CTA button

---

## Recommended Implementation Order

### Phase 1: Foundation
1. Create Rails app with required stack
2. Configure HAML
3. Set up Tailwind CSS 4.x
4. Set up Rails 8 built-in authentication
5. Create base app layout
6. Build shared navigation and flash UI

### Phase 2: Core Models
1. Create Category model
2. Create Snippet model
3. Create Tag and Tagging models
4. Add associations, validations, and indexes
5. Scope everything to authenticated user

### Phase 3: Core Snippet Flows
1. Snippet index
2. Snippet show
3. New/edit forms
4. Create/update/delete actions
5. Favorite toggle
6. Copy action/button UX

### Phase 4: Organization
1. Category CRUD
2. Tag creation/attachment flow
3. Filter by category
4. Filter by tag
5. Favorites page

### Phase 5: Search
1. Add keyword search
2. Add category/language/favorite filters
3. Improve results UI

### Phase 6: Preview
1. Markdown preview
2. HTML preview
3. Source/preview toggle
4. Split view if simple enough

### Phase 7: Polish
1. Refine layout spacing
2. Improve cards and typography
3. Better empty states
4. Better flash/validation states
5. Responsive behavior review

---

## MVP Definition

The MVP is complete when the user can:

1. Sign in
2. Create snippets
3. Edit snippets
4. Delete snippets
5. Categorize snippets
6. Tag snippets
7. Search snippets
8. Filter snippets
9. Favorite snippets
10. Preview HTML and Markdown
11. Copy code easily
12. Use the app through a polished and friendly interface

---

## Nice-to-Have Features

Only implement these after the core product is solid:

- Pin important snippets
- Dark mode
- Import/export snippets
- Duplicate snippet action
- Snippet version history
- Sort options
- Recently viewed snippets
- Keyboard shortcuts
- Code editor enhancement
- Shareable read-only links

---

## Avoid These Mistakes

Do not:
- Ship raw scaffold UI
- Overcomplicate architecture early
- Add too many gems without real need
- Mix heavy business logic into views
- Build features before the core UX feels good
- Ignore empty states and form quality
- Leave the app visually inconsistent
- Expose user data across accounts

---

## Coding Standards

### Controllers
- Keep them thin
- Use before_actions appropriately
- Scope records through current user
- Avoid giant multi-purpose actions

### Models
- Keep associations and validations clear
- Move reusable query logic into scopes when helpful
- Keep business logic readable

### Views
- Use partials for repeated structures
- Keep markup semantic and clean
- Ensure forms and detail pages are easy to use

### Styling
- Maintain consistent spacing and typography
- Reuse visual patterns
- Prefer elegant simplicity over flashy UI

---

## Acceptance Criteria

### Authentication
- Users can log in and out successfully
- Authenticated pages are protected
- Users cannot access other users’ records

### Snippets
- Users can create, edit, view, delete, favorite, and copy snippets
- Snippets support title, description, content, language, filename, category, and tags

### Categories
- Users can create, edit, delete, and filter by category

### Tags
- Users can add tags and filter by them

### Search
- Search returns relevant results from title, description, and content
- Filters work together correctly

### Preview
- Markdown preview renders correctly
- HTML preview works safely and predictably

### UX
- Main flows feel polished
- Navigation is easy to understand
- Empty states are friendly
- Forms are comfortable to use

---

## Definition of Done

A task is only done when:
- The feature works correctly
- The UI is clean and consistent
- The code follows Rails conventions
- Record ownership/security is correct
- Edge cases are reasonably handled
- The feature feels production-minded, not hacked together

---

## Final Instruction

Whenever implementation choices are unclear, choose the option that best supports this goal:

> Build a beautiful, user-friendly Rails 8 snippet manager on Ruby 3.4.8 that helps the user save, find, preview, organize, and reuse code efficiently.

## Additional Instructions

- Always add comments to explain how code works. Always in English.
- Always name database tables, columns, and model attributes in English.
- Optimize for speed. Don't over-explore or over-check your work other than what is absolutely necessary.
- Always read `.ruby-version` and use the specified Ruby version.
- In HAML, write complex Tailwind class combinations using `class: "..."`.
- Prefer moderate border radius values in the UI. Avoid overly large rounded styles unless there is a strong reason.
- Ensure Markdown preview works with the installed stack. Do not assume GFM parser support unless the required parser gem is present.
- Place account information and logout actions where they are easy to find and reach in the UI. Do not bury them at the bottom of the sidebar when a topbar/account area is more usable.
- Whenever the user requests a UI or UX improvement, add that improvement guidance to `AGENTS.md`.
- Use Heroicons for application icons to keep the UI consistent.
- When polishing the UI, reduce excessive rounded corners and prefer a clean, elegant visual rhythm over soft or overly bubbly surfaces.
- Standardize UI radius to `rounded-xl` unless there is a strong reason not to.
- Avoid layered container-inside-container styling that makes the UI feel stacked or overly padded.
- Use a dropdown pattern for account/logout controls in the header instead of a persistent panel style.
- Prefer a modern operational dashboard shell for the authenticated layout: dark structured sidebar, clean top header, bold summary area, and organized content cards.
- Do not use arbitrary/custom Tailwind utility values in views. Prefer standard Tailwind classes only.
- Keep background treatments calm and restrained. Avoid heavy gradients or loud color blocks when opacity-based surfaces can achieve a cleaner result.
- Keep color usage consistent across comparable UI sections. Cards, panels, and content areas that serve the same hierarchy level should share the same surface and border treatment unless there is a clear functional reason to differentiate them.
- Avoid mixing unrelated accent colors across the same page. Choose one restrained accent direction and keep headings, active states, buttons, and hover treatments visually coherent.
- Prefer a restrained palette system: `stone` for surfaces and default text, `sky` for primary actions and active states, `rose` for destructive actions, and `amber` only for small highlight moments such as favorites or pinned indicators.
- When introducing a decorative or display font, keep the primary app UI on the main sans stack and apply the secondary font only to a narrow, intentional surface such as a hero heading or tag title.
- Use `Space Grotesk` for the visible `Codanta` brand wordmark in the UI so the product identity feels distinct, while keeping the rest of the interface on the main sans stack unless there is a clear reason otherwise.
- After every UI change, perform a consistency pass on the surrounding page and related screens. Check surfaces, input backgrounds, spacing, borders, heading hierarchy, color usage, hover states, and button treatments so no single component is left using an older pattern.
- Keep list filter bars compact and efficient. Search, selects, and checkboxes should feel polished and easy to scan at a glance.
- Reuse the same compact filter/control styling patterns across pages so selects, toggles, and actions behave consistently.
- Remove UI elements that do not have a real function yet. Do not keep decorative placeholders or labels without user value.
- Keep checkbox radius consistent with the overall UI system, using `rounded-xl` where checkboxes are custom-styled.
- Flash messages should use subdued opacity-based tones instead of bright solid colors.
- Interactive button controls should use `cursor-pointer`, including submit inputs, buttons, and clickable summaries.
- Custom checkbox wrappers should also use `cursor-pointer`.
- Input fields should have enough contrast and surface definition to read clearly as interactive controls.
- Keep helpers scoped to the relevant domain helper file. Do not leave feature-specific helpers in `ApplicationHelper`.
- Use `bg-white/5` consistently for snippet management input surfaces unless there is a clear functional exception.
- Replace browser-native alert and confirm prompts with a consistent Tailwind-styled modal pattern whenever destructive or interruptive feedback is shown in the UI, including Rails links or forms that use confirmation data attributes.
- Theme switching should default to light mode and use a Rails-friendly JavaScript architecture with persistent user preference storage and coherent light/dark surface treatment across the authenticated shell.
- Form placeholder copy and short UI microcopy should sound professional, neutral, and industry-ready: concise, clear, non-casual, and focused on the user task rather than conversational filler.
- Authentication screens should use precise operational language: headings should state the task clearly, helper text should reduce uncertainty, and placeholders should describe the expected credential or action in a professional tone.
- On authentication forms, secondary recovery actions such as password reset should sit near the relevant field without competing with the main label or submit action. Prefer a subdued helper-link position directly below or adjacent to the related input rather than splitting the field header.
- Centralize recurring visual patterns in `app/assets/tailwind/application.css` as semantic component aliases such as buttons, inputs, panels, chips, and page-heading primitives. Prefer those aliases in views over repeating long utility strings so styling stays maintainable, stable, and easy to evolve.
- When a view needs a new visual pattern, first decide whether it is a one-off or a reusable primitive. Reusable patterns should become a shared alias class; views should express intent with those aliases and keep only local layout utilities inline.
- Keep the Tailwind alias system split by concern under `app/assets/tailwind/styles/` with a thin `application.css` entrypoint. Separate tokens, base rules, and component groups such as typography, surfaces, forms, buttons, metadata, feedback, tables, and pagination so CSS remains navigable as the app grows.
- For deployment, prefer Kamal on a local Indonesian VPS using Ubuntu `24.04 x86_64` as the default production target unless the user explicitly chooses another provider or platform.
- When preparing deployment config or server instructions, optimize for a single-server Kamal setup on a local VPS with Docker, SSH access, persistent volume storage for SQLite, and a simple production footprint appropriate for a personal project.
- Keep Markdown documentation files in `docs/` whenever they are project guides, deployment notes, operational runbooks, or other non-root reference documents. Reserve root-level `.md` files for primary entry documents such as `README.md` and `AGENTS.md`.
- Protect forms that are reachable without authentication with layered anti-bot controls appropriate for Rails conventions, such as rate limits plus lightweight verification like honeypot fields and signed timing checks, before considering heavier third-party CAPTCHA services.
- Long-form public policy or legal content such as Terms of Service and Privacy Policy should be stored in structured, maintainable data files and rendered through shared templates or helpers rather than hard-coded as large blocks inside view files.
