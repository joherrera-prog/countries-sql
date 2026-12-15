# Countries SQL Practice

SQL practice project for **Module 4 (Databases) → Querying Data with SQL** of the Grid Dynamics Java internship.
It models continents, countries and people (with multiple citizenships) in PostgreSQL and contains the queries required by the module.

## Requirements

- Docker with Docker Compose v2 (for example, Docker Desktop)
- Optional: a SQL client such as IntelliJ IDEA Ultimate (Database tool) or `psql`

## Setup

1. Create your local environment file from the template:

   ```bash
   cp .env.example .env
   ```

2. Edit `.env` and set your own values. `POSTGRES_PORT` is the port exposed on your machine; choose a free one (for example `5433` if `5432` is already in use).

   | Variable | Description |
   |---|---|
   | `POSTGRES_DB` | Database name created on first start |
   | `POSTGRES_USER` | Database user created on first start |
   | `POSTGRES_PASSWORD` | Password for that user |
   | `POSTGRES_PORT` | Host port mapped to the container port `5432` |

   > These values are applied **only when the volume is empty**. Changing them later does not modify an existing database.

3. Validate the configuration (prints nothing when valid):

   ```bash
   docker compose config --quiet
   ```

4. Start the database in the background:

   ```bash
   docker compose up -d
   ```

5. Verify that it is running and accepting connections:

   ```bash
   docker compose ps
   docker compose exec db sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -c "SELECT current_database(), version();"'
   ```

## Connecting from a SQL client

Use host `127.0.0.1`, the port from `POSTGRES_PORT`, and the database, user and password from `.env`.

## Stopping and resetting

| Command | Effect |
|---|---|
| `docker compose stop` | Stops the container; data is kept |
| `docker compose start` | Starts the existing container again |
| `docker compose down` | Removes the container and network; data is kept in the volume |
| `docker compose down -v` | **Also deletes the volume and all data** |

## Project structure

```text
.
├── compose.yaml    # PostgreSQL service definition
├── .env.example    # Template for local environment variables
├── .env            # Local values (not versioned)
├── README.md
├── db/
│   └── 01-schema.sql   # Tables and constraints, run on first container start
├── db/
│   ├── 01-schema.sql   # Tables and constraints, run on first container start
│   └── 02-data.sql     # Sample data with edge cases, run after the schema
```



## Running the queries

The queries live in `queries/` and are **not** executed on startup.
Run them from any SQL client connected to the database (for example, the IntelliJ Query Console),
or from the terminal:

```bash
docker compose exec -T db sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"' < queries/countries.sql
```

To reset the database to the initial schema and sample data:

```bash
docker compose down -v
docker compose up -d
```