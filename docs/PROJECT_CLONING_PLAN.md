# Project Cloning Plan

This document explains how to copy the Codanta project into a new product with a different Project Identity while preserving the reusable technical foundation.

The goal is to reuse the right parts of the codebase without carrying over the wrong product assumptions.

## Objective

Create a new Rails product by cloning this project as a starter foundation, then replacing the product-specific identity, workflows, copy, domain model, and UI surfaces that are tied to Codanta.

This plan is designed to avoid two common mistakes:

- copying too little and rebuilding solved infrastructure
- copying too much and shipping a product that still feels like Codanta underneath

## What Should Be Treated As Reusable Foundation

These areas are strong candidates for reuse:

- Rails 8 app structure
- Ruby and deployment stack
- Tailwind CSS architecture
- HAML layout patterns
- importmap JavaScript structure
- authentication foundation
- topbar and sidebar shell patterns
- flash handling
- confirm and alert dialog system
- theme switching
- public-form anti-bot protection
- Kamal deployment setup
- documentation structure in `docs/`

These pieces are mostly implementation infrastructure rather than Codanta-specific product logic.

## What Must Be Replaced For A New Project Identity

These areas should be reviewed and usually replaced:

- product name
- favicon and brand assets
- page titles and metadata
- auth page copy
- legal document copy
- dashboard messaging
- domain models tied to snippets
- search language and filter labels
- empty states
- onboarding and helper text
- monetization strategy and documentation

If these are not changed thoroughly, the cloned app will feel like a renamed version of Codanta rather than a new product.

## Recommended Cloning Strategy

Use a two-layer approach:

### Layer 1: platform foundation

Keep and adapt:

- deployment
- auth
- UI system
- JS architecture
- theming
- legal page framework
- docs structure

### Layer 2: product identity

Replace:

- domain entities
- primary workflows
- brand voice
- navigation labels
- product visuals
- public messaging

This separation makes the clone easier to maintain and less likely to leak old assumptions.

## Phase 1: Create The New Project Copy

Recommended sequence:

1. Duplicate the repository into a new project directory.
2. Rename the app-level identifiers.
3. Update the Git remote so the new project has its own repository history destination.
4. Review all project-level config and branding before any domain work starts.

Suggested checks:

- app name in layout title
- deployment config
- favicon files
- manifest values
- README and docs
- legal pages

## Phase 2: Replace Product Identity

The new project should define its identity early, before feature changes spread through the app.

Replace at minimum:

- product name and wordmark
- product description
- auth page marketing text
- favicon and logo
- legal entity references if needed
- default colors only if the new identity truly requires them

Files that usually need review:

- `AGENTS.md`
- `README.md`
- `app/views/layouts/application.html.haml`
- `app/views/shared/_topbar.html.haml`
- `app/views/shared/_sidebar.html.haml`
- `public/icon.svg`
- `public/icon.png`
- `config/deploy.yml`
- `config/legal_documents.yml`

## Phase 3: Replace The Domain Model

This is the most important identity shift.

If the new product is not a snippet manager, review and likely replace:

- `Snippet`
- `Category`
- `Tag`
- `Tagging`
- related controllers
- related helpers
- related views
- search logic
- dashboard metrics

If the new product still uses a library-style content model, the current structure may be partially reusable. If not, remove or refactor aggressively instead of trying to rename everything superficially.

## Phase 4: Replace Product Flows

A new identity requires new user tasks.

Review and redesign:

- main navigation
- dashboard purpose
- list/index pages
- detail pages
- creation forms
- action buttons
- empty states
- filters
- search model

The rule is simple:

> do not let old workflow assumptions define the new product.

## Phase 5: Audit Reusable UI Components

The alias CSS architecture can be reused, but the semantic meaning of components should be reviewed.

Safe to keep:

- `ui-btn`
- `ui-input`
- `ui-panel`
- `ui-flash`
- `ui-page-*`

Needs review:

- component labels tied to snippets
- icon choices tied to code workflow
- helper copy embedded in views

If the new product has a different tone or market, the UI system should stay structurally consistent but visually and verbally adjusted.

## Phase 6: Review Security And Legal Surfaces

Even in a clone, these should not be left as inherited defaults.

Review:

- Terms of Service
- Privacy Policy
- public-form protection
- account deletion behavior
- data retention assumptions
- privacy/security documentation

The legal framework can be reused structurally, but the actual policy content must match the new product.

## Phase 7: Review Documentation

The new project should inherit the documentation system, not the existing product documents unchanged.

Recommended actions:

- rewrite `README.md`
- keep project-specific plans in `docs/`
- replace deployment hostnames and domain references
- remove Codanta monetization documents unless they still apply
- create a fresh privacy/security position document for the new product

## Files To Review First

These files should be reviewed immediately after cloning:

- `AGENTS.md`
- `README.md`
- `config/routes.rb`
- `config/deploy.yml`
- `config/legal_documents.yml`
- `app/views/layouts/application.html.haml`
- `app/views/shared/_topbar.html.haml`
- `app/views/shared/_sidebar.html.haml`
- `app/models/`
- `app/controllers/`
- `app/views/`
- `docs/`

## Practical Refactor Order

The safest order for a clone is:

1. rename identity and deployment config
2. replace docs and legal content
3. redefine domain model
4. refactor controllers and routes
5. refactor views and navigation
6. clean up UI details
7. run consistency and security review

This order prevents product confusion from spreading across the codebase.

## What Not To Do

- Do not only change the logo and product name.
- Do not keep Codanta-specific copy in auth, dashboard, or empty states.
- Do not keep snippet-based models if the new product has a different core entity.
- Do not leave old docs in place if they no longer reflect the cloned product.
- Do not let deployment or legal settings carry over blindly.

## When Cloning Is Worth It

Cloning this project is a good strategy when the new product still benefits from:

- authenticated user accounts
- private user-owned records
- CRUD-heavy workflows
- a dashboard-style application shell
- forms, filters, and content organization
- small-team or solo-founder deployment constraints

If the new product is radically different, such as an API-only service or a public content platform, a lighter extraction of reusable patterns may be better than cloning the whole app.

## Definition Of A Successful Clone

A successful clone should:

- retain the strong technical foundation
- remove Codanta-specific product assumptions
- feel internally coherent as a new product
- have its own docs, legal position, and deploy setup
- avoid carrying dead models, views, and copy from the original app

## Final Guidance

Treat Codanta as a productized starter foundation, not as a template to rename superficially.

The correct cloning mindset is:

> preserve infrastructure, replace identity, and rebuild the product layer with intention.
