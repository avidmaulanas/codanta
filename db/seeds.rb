# Seed a small realistic workspace so the app is useful immediately after setup.
user = User.find_or_initialize_by(email_address: "demo@codanta.app")
user.password = "password123"
user.password_confirmation = "password123"
user.save!

backend = user.categories.find_or_create_by!(name: "Backend")
frontend = user.categories.find_or_create_by!(name: "Frontend")
devops = user.categories.find_or_create_by!(name: "DevOps")

[
  {
    title: "Rails authenticated before_action",
    description: "A reusable controller concern pattern for protecting owner-scoped resources.",
    content: <<~RUBY,
      class ProjectsController < ApplicationController
        before_action :require_project

        private

        def require_project
          @project = current_user.projects.find(params[:id])
        end
      end
    RUBY
    language: "ruby",
    filename: "projects_controller.rb",
    category: backend,
    favorite: true,
    tag_names: "rails, auth, controller"
  },
  {
    title: "Responsive dashboard card",
    description: "A clean card layout with Tailwind utilities for dashboard surfaces.",
    content: <<~HTML,
      <section class="rounded-[2rem] border border-white/10 bg-white/5 p-6">
        <p class="text-sm text-stone-400">Active projects</p>
        <h2 class="mt-3 text-3xl font-semibold text-white">12</h2>
      </section>
    HTML
    language: "html",
    filename: "dashboard_card.html",
    category: frontend,
    favorite: false,
    tag_names: "tailwind, dashboard, ui"
  },
  {
    title: "Deployment checklist",
    description: "Markdown notes for a safe production deploy.",
    content: <<~MARKDOWN,
      ## Before deploy

      - Run migrations
      - Verify environment variables
      - Check error tracking

      ```bash
      bin/rails db:migrate
      ```
    MARKDOWN
    language: "markdown",
    filename: "deploy_checklist.md",
    category: devops,
    favorite: true,
    tag_names: "deploy, checklist, markdown"
  }
].each do |attributes|
  snippet = user.snippets.find_or_initialize_by(title: attributes[:title])
  snippet.assign_attributes(attributes.except(:tag_names))
  snippet.tag_names = attributes[:tag_names]
  snippet.save!
end
