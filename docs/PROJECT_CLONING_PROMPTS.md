# Project Cloning Prompt Templates

This document contains reusable prompt templates for cloning the Codanta project into a new product with a different Project Identity.

Use these prompts when you want an AI coding agent to perform the cloning work in a structured way.

## How To Use These Prompts

A good cloning prompt should always define:

- the new product name
- the new product type
- what should be reused
- what must be replaced
- the current phase or scope
- whether the original project must remain untouched

If those are not stated clearly, the clone work often becomes inconsistent.

## Template 1: Full Clone Prompt

Use this when starting the clone from zero.

```text
Clone this project into a new product named [NEW_PRODUCT_NAME].

The new product is: [SHORT_PRODUCT_DESCRIPTION].

Use the current project only as a technical foundation. Reuse the Rails stack, authentication foundation, deployment setup, JavaScript architecture, Tailwind alias system, theme system, flash/dialog infrastructure, and docs structure where appropriate.

Replace all Codanta-specific identity and product assumptions, including:
- product name
- branding
- favicon
- legal content
- routes and navigation
- domain models
- page copy
- empty states
- dashboard purpose
- search/filter language

Follow:
- docs/PROJECT_CLONING_PLAN.md
- docs/PROJECT_CLONING_CHECKLIST.md

Work in the recommended sequence and keep the new product internally coherent. Do not leave old Codanta wording or snippet-specific logic unless it is intentionally reused for the new product.
```

## Template 2: Identity-First Prompt

Use this when you only want the first phase done.

```text
Start cloning this project into a new product named [NEW_PRODUCT_NAME].

For this phase, only do the identity replacement work:
- update product name
- update brand copy
- update favicon and brand assets
- update layout titles and metadata
- update auth page copy
- update legal content
- update deployment host references if needed

Do not refactor the main domain models yet.

Follow:
- docs/PROJECT_CLONING_PLAN.md
- docs/PROJECT_CLONING_CHECKLIST.md
```

## Template 3: Domain Refactor Prompt

Use this after identity work is already done.

```text
Continue the cloned project and refactor the product layer to match this new domain:

[DESCRIBE_THE_NEW_DOMAIN_MODEL]

Replace the old Codanta snippet-management model where necessary. Review and update:
- models
- routes
- controllers
- views
- helpers
- filters
- navigation
- dashboard

Preserve the reusable infrastructure where it still fits.

Follow the domain replacement guidance in:
- docs/PROJECT_CLONING_PLAN.md
- docs/PROJECT_CLONING_CHECKLIST.md
```

## Template 4: Safe Incremental Prompt

Use this when you want the work broken into narrow phases.

```text
Clone this project into a new product named [NEW_PRODUCT_NAME], but do the work incrementally.

Current phase only:
[DESCRIBE_ONE_NARROW_PHASE]

Do not start later phases yet.

Preserve technical foundation where reusable, but remove or rewrite product-specific Codanta behavior within the current scope.

Use:
- docs/PROJECT_CLONING_PLAN.md
- docs/PROJECT_CLONING_CHECKLIST.md
```

## Template 5: Original Project Safety Prompt

Use this when the original app must remain stable and untouched.

```text
Prepare a clone plan and implementation approach for turning this project into [NEW_PRODUCT_NAME], but do not modify the current product identity or production deployment of the existing project.

Treat the current app as the source foundation only.

If code changes are made in this repository, limit them to cloning documentation, preparation steps, or extraction of reusable infrastructure. Do not break or rename the current product in place.
```

## Template 6: Product-Specific Prompt

Use this when you already know what the new app is.

```text
Clone this project into a new product called [NEW_PRODUCT_NAME].

The new product is a [TYPE_OF_PRODUCT] for [TARGET_USER].

Core workflow:
[DESCRIBE_PRIMARY_USER_FLOW]

Reuse:
- auth
- deploy setup
- JS architecture
- theme system
- dialog system
- CSS alias architecture

Replace:
- snippet-specific data model
- snippet-specific copy
- snippet-specific navigation
- legal content
- branding

Follow:
- docs/PROJECT_CLONING_PLAN.md
- docs/PROJECT_CLONING_CHECKLIST.md

Start with the minimum refactor needed to make the new product identity and primary workflow coherent.
```

## Recommended Prompt Style

The best prompts are:

- concrete
- phased
- product-aware
- explicit about reuse vs replacement

The worst prompts are vague prompts like:

```text
copy project ini jadi app lain
```

That is too broad and usually leads to half-renamed product surfaces.

## Recommended Prompt Formula

If you want a simple formula, use this:

```text
Clone this project into [NEW_PRODUCT_NAME], a [PRODUCT_TYPE].
Reuse [FOUNDATION_TO_KEEP].
Replace [PRODUCT_SPECIFIC_PARTS_TO_REPLACE].
Current phase: [CURRENT_PHASE].
Follow docs/PROJECT_CLONING_PLAN.md and docs/PROJECT_CLONING_CHECKLIST.md.
```

## Final Advice

For best results, always include:

- what the new app actually does
- who it is for
- what must stay
- what must go
- what phase should be done now

That is the difference between a controlled clone and an inconsistent fork.
