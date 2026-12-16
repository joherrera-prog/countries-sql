# Learning Notes — Querying Data with SQL

## Schema design

- **Many-to-many needs an association table.** A single `country_id` in `people`
  could store only one
  citizenship, and "no citizenship" would be an ambiguous `NULL`. In
  `citizenships`, every row is one
  citizenship: 0 rows = none, N rows = N citizenships.
- **Composite primary key** `(person_id, country_id)` prevents storing the same
  citizenship twice.
- **PostgreSQL does not index foreign keys automatically.** The composite PK
  already covers lookups by
  `person_id` (leading column), but not by `country_id`, so it got its own
  index.
- **Naming conventions** (`pk_`, `fk_`, `uq_`, `ck_`, `ix_`) make constraint
  errors self-explanatory.
- `NOT NULL` does not reject `''`; a `CHECK (btrim(name) <> '')` does.
- `GENERATED ALWAYS AS IDENTITY` is the SQL-standard replacement for `SERIAL`.

## Docker initialization

- Scripts in `/docker-entrypoint-initdb.d/` run **only when the data volume is
  empty**, in **alphabetical** order (`01-` before `02-`; zero-padding avoids
  `10-` running before `2-`).
- Two PostgreSQL containers can run at the same time: they share the internal
  port `5432` but need
  different host ports, container names and volumes.

## Seed data

- A data-modifying CTE (`WITH p AS (INSERT ... RETURNING id) INSERT ...`) uses a
  generated id right away,
  which is required when names are not unique.
- A misspelled value in `WHERE name IN (...)` silently inserts nothing, so the
  script ends with a
  `DO $$ ... RAISE EXCEPTION` guard inside the transaction.
- A single quote inside a string is escaped by doubling it: `'O''Brien'`.

## Queries

- **`COUNT(*)` vs `COUNT(column)`.** After a `LEFT JOIN`, a group without
  matches still has one row
  full of `NULL`s: `COUNT(*)` returns 1, `COUNT(column)` returns 0.
- **`WHERE` vs `HAVING`.** `WHERE` filters rows before grouping; `HAVING`
  filters groups and can use
  aggregates.
- **Three-valued logic.** Any comparison with `NULL` is `UNKNOWN`, and `WHERE`/
  `HAVING` keep only `TRUE`.
  That is why `NOT IN` with a `NULL` in the subquery returns nothing, and why
  `NOT EXISTS` is safer.
- **Ties.** `ORDER BY ... LIMIT 1` hides ties. Comparing against `MAX`/`MIN` or
  using `RANK()` returns
  all of them (longest name: 2 countries; least people: 10 countries).
- **Window functions.** `GROUP BY` collapses rows;
  `RANK() OVER (PARTITION BY ...)` ranks rows inside
  each group without collapsing them, so the "smallest country per continent"
  keeps the country name.
- **`COUNT(DISTINCT ...)`** avoids counting a person twice when they hold two
  citizenships in the same
  continent.
- **Self-join** with `p1.id < p2.id` returns each pair of homonyms once, without
  self-pairs or mirrored
  pairs.
- **`LIKE` vs `ILIKE`.** `ILIKE` is case-insensitive; it also matches the
  lowercase "f" in
  "Central African Republic".
- **Mean is sensitive to outliers.** Monaco and Singapore raise the average
  density so much that only
  3 countries are above it.
- **Population vs people.** `countries.population` is a statistic; the `people`
  table holds only the
  rows we loaded. Queries 12–16 count rows, not populations.
- Dividing by a `NUMERIC` column avoids integer division.

## Open questions for the mentor

- Should "average density" be the mean of country densities or total
  population / total area?
- Is returning all tied rows the expected answer when the task says "the
  country"?