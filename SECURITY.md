# Security

Use the Security tab for private reporting when enabled, or request a private channel from the maintainer. Include the affected commit, runtime and a minimal synthetic example. Remove credentials, customer data and logs with identifiers.

## Deployment boundaries

Use a disposable local database. No production table is altered. Lock contention, batching and schema-dependent application changes need separate rehearsal.
