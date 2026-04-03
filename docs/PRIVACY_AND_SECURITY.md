# Privacy and Security Status

This document describes the current privacy and security posture of Codanta as implemented in the project today.

It is intended as an operational and product reference, not as a regulatory certification or formal compliance statement.

## Summary

Codanta already includes a solid security baseline for a single-server personal or small-team Rails application:

- authenticated access for core product areas
- per-user data isolation in controllers
- hashed passwords through Rails authentication primitives
- signed session cookies
- HTTPS enforcement in production
- lightweight anti-bot protection on public forms
- sanitized HTML and Markdown preview rendering
- public legal pages for Terms of Service and Privacy Policy

This is appropriate for a production-minded personal tool or small SaaS deployment. It should not yet be described as enterprise-grade or compliance-ready for sensitive regulated workloads.

## What Is Already Implemented

### Authentication and session handling

- Codanta requires authentication for application features by default.
- Public access is explicitly limited to login, registration, password reset, and legal pages.
- Passwords are stored using Rails `has_secure_password`, which relies on password hashing rather than plaintext storage.
- Session state is tracked with a signed cookie and persisted server-side through the `sessions` table.
- Logout and account deletion paths terminate access cleanly.

Relevant files:

- [`app/controllers/concerns/authentication.rb`](../app/controllers/concerns/authentication.rb)
- [`app/models/user.rb`](../app/models/user.rb)
- [`app/models/session.rb`](../app/models/session.rb)

### User data isolation

- Snippets, categories, and tags are scoped through `current_user`.
- Record lookups use owner-scoped queries rather than global lookups.
- This reduces the risk of one user accessing another user's records through guessed IDs.

Relevant files:

- [`app/controllers/snippets_controller.rb`](../app/controllers/snippets_controller.rb)
- [`app/controllers/categories_controller.rb`](../app/controllers/categories_controller.rb)
- [`app/controllers/tags_controller.rb`](../app/controllers/tags_controller.rb)

### Public form abuse protection

- Public forms use controller rate limiting on sensitive entry points.
- A honeypot field is included to catch simplistic bot submissions.
- A signed timing token is used so forms submitted unrealistically fast can be rejected.
- Rejection messages are intentionally generic to avoid exposing internal detection rules.

Relevant files:

- [`app/controllers/concerns/public_form_protection.rb`](../app/controllers/concerns/public_form_protection.rb)
- [`app/controllers/sessions_controller.rb`](../app/controllers/sessions_controller.rb)
- [`app/controllers/registrations_controller.rb`](../app/controllers/registrations_controller.rb)
- [`app/controllers/passwords_controller.rb`](../app/controllers/passwords_controller.rb)

### Transport security and host protection

- Production is configured to force SSL behind Kamal Proxy.
- Host authorization is configured to allow the deployed host explicitly.
- The Kamal health check path `/up` is excluded from HTTPS redirect so deploy health checks remain valid.

Relevant files:

- [`config/environments/production.rb`](../config/environments/production.rb)
- [`config/deploy.yml`](../config/deploy.yml)

### Content safety in preview rendering

- Markdown preview is rendered and sanitized before display.
- HTML preview is sanitized to avoid unsafe rendering behavior in the app interface.

Relevant files:

- [`app/helpers/snippets_helper.rb`](../app/helpers/snippets_helper.rb)

### Data deletion and transparency

- Users can delete their own account from the application.
- Public Terms of Service and Privacy Policy pages describe service behavior at a professional baseline.

Relevant files:

- [`app/controllers/accounts_controller.rb`](../app/controllers/accounts_controller.rb)
- [`config/legal_documents.yml`](../config/legal_documents.yml)
- [`app/controllers/legal_pages_controller.rb`](../app/controllers/legal_pages_controller.rb)

## Current Limitations

Codanta still has important limits that should be understood clearly:

- No multi-factor authentication is implemented.
- No encryption-at-rest layer is applied specifically to snippet content.
- No formal audit trail exists for sensitive account actions.
- No role-based access model exists beyond single-owner account scoping.
- No dedicated secrets-detection or sensitive-content scanning exists for stored snippets.
- No formal backup, retention, or restoration policy is enforced at the application level.
- SQLite on a single VPS is operationally simple, but it is not the strongest foundation for advanced security or compliance requirements.

## Privacy Position

Codanta supports a reasonable privacy baseline for a developer productivity tool:

- user records are isolated by account
- only required account and operational data are processed
- legal pages explain the general data-handling model
- account deletion is available

However, privacy support should still be described carefully:

- this is not a verified compliance program
- this is not yet positioned for highly sensitive regulated data
- operational processes such as retention, export, and incident response are still lightweight

## Recommended Next Hardening Steps

These are the highest-value improvements if stronger privacy and security guarantees are needed:

1. Add multi-factor authentication for account access.
2. Make session cookies explicitly `secure` in production if not already enforced through environment behavior.
3. Add structured audit logs for login, password reset, account deletion, and destructive snippet actions.
4. Add optional email verification for new registrations.
5. Add stronger bot protection only if abuse appears in practice, such as a challenge step on repeated suspicious activity.
6. Define backup and restore procedures for the VPS volume and SQLite data.
7. Consider PostgreSQL if the app grows beyond a single-server personal footprint.
8. Add a documented incident response and retention policy if the service is used by external customers.

## Practical Positioning

It is reasonable to say:

> Codanta includes foundational protections for authentication, account-scoped data access, transport security, public-form abuse prevention, and safe content rendering.

It is not yet reasonable to say:

- enterprise-grade security
- compliance-certified privacy controls
- suitable for regulated secrets or high-sensitivity records without further hardening

## Last Reviewed

- Date: 2026-04-03
- Scope: current repository implementation
