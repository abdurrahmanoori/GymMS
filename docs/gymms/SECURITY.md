# Security, roles and backup

## Local identity
First launch requires creating a local Admin with unique case-normalized username and password; no hard-coded default, email verification, remote signup or token requirement. Store password hash envelope (algorithm, version, salt and parameters), never plaintext or reversible password. Prefer vetted Argon2id with unique cryptographic salt and calibrated parameters on both targets; verify package/platform support, use vetted alternative if required, record decision. Rate-limit failed attempts, lock on inactivity, logout and clear protected state; admin can reset operator password with audit. Define owner recovery process before release; do not implement a universal backdoor. Keep at least one active Admin; cannot remove last Admin or self-lockout accidentally.

## Permissions
Admin gets all permissions, Operator starts with least privilege. Admin can configure operator roles; permissions are stable keys, default deny. UI hides disabled operations but application services enforce checks on every use case; query access also restricted. Re-check when roles/users change; disable invalid session. No trust in editable UI preferences.

| Permission | Admin | Operator default |
|---|---|---|
| calendar.read, customers.read, customers.create, customers.update | yes | yes |
| bookings.read, bookings.create, bookings.complete, bookings.no_show | yes | yes |
| bookings.cancel, bookings.fee_waive | yes | no |
| contracts.read, contracts.create | yes | yes |
| contracts.terminate, contracts.renew | yes | no |
| payments.create, payments.read | yes | yes |
| payments.refund, payments.reverse, invoices.adjust | yes | no |
| discounts.apply, pricing.override, pricing.manage | yes | no |
| courts.manage, schedules.manage, closures.manage | yes | no |
| expenses.read, expenses.create, expenses.correct | yes | no |
| reports.operational.read | yes | yes |
| reports.financial.read, customers.statement.read | yes | no |
| users.manage, roles.manage, audit.read, settings.manage | yes | no |
| backup.create, backup.restore, data.export | yes | no |

This matrix is a conservative proposed default, configurable by Admin except system safeguards. Review access to sensitive customer/debt data per business operation. Operators may see minimum outstanding information necessary to take payments; full statements need separate permission.

## Audit
Append-only application audit for price changes, role changes, bookings/contract lifecycle, overrides, payments, allocations, refunds, expenses, closure, backup/restore. Actor, UTC timestamp, entity ID, action, reason, safe before/after and operation ID. Audit within the same transaction as business change. Never store password hashes, secrets or unnecessary personal data in audit. Local OS administrators can tamper with files; RBAC/audit are not a guarantee against device owner or forensic access. Consider OS encryption and restricted file permissions; do not claim SQLite encrypted unless implemented and verified.

## Backup/restore
Manual backup, periodic backup while app runs and pre-migration backup; use SQLite online backup API or verified consistent snapshot mechanism, never copy live main file alone in WAL mode. Include schema version, createdAt, checksum, installation identity; protect backup confidentiality and prompt for external storage. Retention policy configurable. Restore only with authorization, validate integrity/schema/FKs and compatibility on a separate temporary file, take current backup, close DB, replace atomically where supported, reopen/migrate and verify; rollback on failure. No silent overwrite of newer data. Restore audit after reopening; log failure without PII. Test external backup and lost-device recovery. Export only authorized data.

## Commercial licensing (later)
Optional offline signed license: private signing key remains with vendor; app embeds public verification key, signed customer/license/features/validity. Clock tampering and reverse engineering limit enforcement. Never prevent access to backups or trap customer records. No licensing server in v1.
