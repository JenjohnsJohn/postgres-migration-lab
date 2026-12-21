# postgres-migration-lab

Rehearse a PostgreSQL backfill and rollback on temporary records.

## Run and test

Use a clean checkout. CI runs the same commands.

```sh
sudo -u postgres psql -X -d postgres -v ON_ERROR_STOP=1 < test.sql
```

## Example

On an Ubuntu test machine with a local PostgreSQL service, start the service before running the test. The script adds a column, fills every row, enforces a constraint and then rolls back to a savepoint. Look for the full count after reversal.

## Limitations

Use a disposable local database. No production table is altered. Lock contention, batching and schema-dependent application changes need separate rehearsal.

[Contribute](CONTRIBUTING.md) · [Security](SECURITY.md) · [MIT](LICENSE)
