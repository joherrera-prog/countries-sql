-- Schema for Module 4 -> Querying Data with SQL.
-- Executed automatically by the postgres image only when the data volume is empty.

BEGIN;

CREATE TABLE IF NOT EXISTS continents
(
    id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    CONSTRAINT uq_continents_name UNIQUE (name),
    CONSTRAINT ck_continents_name_not_blank CHECK (btrim(name) <> '')
);

CREATE TABLE IF NOT EXISTS countries
(
    id           INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name         TEXT           NOT NULL,
    continent_id INTEGER        NOT NULL,
    population   BIGINT         NOT NULL,
    area_km2     NUMERIC(12, 2) NOT NULL,
    CONSTRAINT uq_countries_name UNIQUE (name),
    CONSTRAINT fk_countries_continent
        FOREIGN KEY (continent_id) REFERENCES continents (id) ON DELETE RESTRICT,
    CONSTRAINT ck_countries_population_non_negative CHECK (population >= 0),
    CONSTRAINT ck_countries_area_positive CHECK (area_km2 > 0)
);

CREATE INDEX IF NOT EXISTS ix_countries_continent_id ON countries (continent_id);

CREATE TABLE IF NOT EXISTS people
(
    id        INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    CONSTRAINT ck_people_full_name_not_blank CHECK (btrim(full_name) <> '')
);

CREATE TABLE IF NOT EXISTS citizenships
(
    person_id  INTEGER NOT NULL,
    country_id INTEGER NOT NULL,
    CONSTRAINT pk_citizenships PRIMARY KEY (person_id, country_id),
    CONSTRAINT fk_citizenships_person
        FOREIGN KEY (person_id) REFERENCES people (id) ON DELETE CASCADE,
    CONSTRAINT fk_citizenships_country
        FOREIGN KEY (country_id) REFERENCES countries (id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS ix_citizenships_country_id ON citizenships (country_id);

COMMIT;