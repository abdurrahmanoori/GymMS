# GymMS documentation
Version 1.0 | 2026-12-03 | Design baseline, not implementation status.

These files are the authoritative GymMS project specification. Other files in docs/, docs/src/, docs/site/, tools/ and packages/kite_ui describe inherited Kite capabilities, not GymMS requirements. Start with the root AGENTS.md.

| Document | Responsibility |
|---|---|
| [Requirements](REQUIREMENTS.md) | Confirmed scope and functional requirements |
| [Business rules](BUSINESS_RULES.md) | Scheduling, lifecycle and invariants |
| [Pricing](PRICING_DESIGN.md) | Tariff selection and immutable snapshots |
| [Finance](FINANCIAL_DESIGN.md) | Invoices, allocations, corrections and reports |
| [Database](DATABASE_DESIGN.md) | Logical schema and constraints |
| [Architecture](ARCHITECTURE.md) | Flutter boundaries and local storage |
| [Security](SECURITY.md) | Roles, permissions, audit, recovery |
| [UI guidelines](UI_GUIDELINES.md) | Calendar, forms, languages and accessibility |
| [Development plan](DEVELOPMENT_PLAN.md) | Sequencing, scope and release gates |
| [Coding standards](CODING_STANDARDS.md) | Implementation conventions |
| [Acceptance tests](TEST_CASES.md) | Required verification scenarios |
| [Decisions](DECISIONS.md) | Confirmed decisions, defaults and open policies |
| [Template migration](TEMPLATE_MIGRATION.md) | Existing Kite code and retirement plan |
| [GitHub workflow](GITHUB_WORKFLOW.md) | Mandatory issue lifecycle, Project status, delivery gates and reconciliation |

Update the owning document when a rule changes; cross-reference rather than duplicating rules. Confirmed user requirements outrank proposed defaults. No document implies a feature is implemented. Keep the roadmap status based on actual code and tests.
