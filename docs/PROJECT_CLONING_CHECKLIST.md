# Project Cloning Checklist

This checklist turns the cloning plan into an execution sequence you can follow when creating a new product from the Codanta foundation.

Use it after duplicating the repository into a new project directory.

## Stage 1: Create The New Working Copy

- Copy the project into a new folder.
- Initialize or reconnect the Git remote for the new product.
- Confirm Ruby, Rails, and dependencies still boot correctly.
- Run the app before changing product logic so you know the base clone works.

Verification:

```bash
bundle install
bin/rails db:prepare
bin/rails runner 'puts :ok'
```

## Stage 2: Replace Identity

- Replace the product name everywhere.
- Replace the favicon and brand asset files.
- Replace page titles and public metadata.
- Replace auth-page marketing text and helper text.
- Replace legal document content with product-specific policy text.

Primary files to review:

- `README.md`
- `AGENTS.md`
- `config/deploy.yml`
- `config/legal_documents.yml`
- `app/views/layouts/application.html.haml`
- `app/views/shared/_topbar.html.haml`
- `public/icon.svg`
- `public/icon.png`

## Stage 3: Decide The New Core Domain

Answer these questions before changing models:

- What is the main record in the new product?
- Does it still need categories and tags?
- Is the user workflow still private and account-scoped?
- Is the new product CRUD-heavy or workflow-heavy?
- Which existing models can be reused directly, partially, or not at all?

Output for this stage:

- a short product identity definition
- a list of keep / modify / replace models

## Stage 4: Replace Routes And Navigation

- Remove old route names that are too Codanta-specific.
- Rewrite sidebar and topbar navigation.
- Replace dashboard entry points to match the new product.
- Remove pages that do not belong to the new workflow.

Review:

- `config/routes.rb`
- `app/views/shared/_sidebar.html.haml`
- `app/views/shared/_topbar.html.haml`
- `app/controllers/dashboard_controller.rb`

## Stage 5: Replace The Main Workflow

- Rewrite the primary index page.
- Rewrite the primary detail page.
- Rewrite create and edit flows.
- Rewrite filters, search labels, and empty states.
- Remove snippet-specific terminology from buttons and field labels.

Review:

- `app/controllers/`
- `app/views/`
- `app/helpers/`

## Stage 6: Audit Shared Components

Keep:

- layout shell
- theme toggle
- dialog system
- flash system
- CSS alias architecture
- public-form protection

Review carefully:

- helper text in views
- icon choices
- empty states
- legal links
- dashboard widgets

## Stage 7: Clean Documentation

- Rewrite `README.md` for the new product.
- Move new project plans into `docs/`.
- Remove old monetization, privacy, or legal-position docs if they no longer apply.
- Add a fresh deployment guide if infrastructure differs.

## Stage 8: Security And Legal Review

- confirm auth flows still match the new product
- confirm data ownership is still scoped correctly
- confirm preview or content rendering is still safe
- confirm legal documents match actual data handling
- confirm domain, deploy, and host settings are correct

## Stage 9: Final Consistency Pass

- review terminology across UI
- review button labels and microcopy
- review page hierarchy
- review icon usage
- review theme consistency
- review empty states
- review route naming

## Recommended Working Sequence

If you want the safest path, execute in this order:

1. make the clone boot
2. rename identity
3. define new core domain
4. replace routes and navigation
5. rebuild main workflow
6. remove unused old product code
7. rewrite docs
8. run a final consistency pass

## Completion Criteria

The clone is ready only when:

- no visible Codanta-specific wording remains unless intentionally reused
- domain models match the new product
- docs reflect the new product
- deploy config reflects the new product
- legal content reflects the new product
- the app feels like a coherent product, not a renamed fork
