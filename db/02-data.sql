
-- Edge cases included on purpose:
--   * a continent without countries (Antarctica)
--   * two countries tied for the longest name (32 characters)
--   * countries without people in the people table
--   * people without citizenship
--   * people with the same name (three "John Smith", two "Maria Garcia")

BEGIN;

INSERT INTO continents (name)
VALUES ('Africa'),
       ('Antarctica'),
       ('Asia'),
       ('Europe'),
       ('North America'),
       ('Oceania'),
       ('South America');

INSERT INTO countries (name, continent_id, population, area_km2)
SELECT v.name, ct.id, v.population, v.area_km2
FROM (VALUES ('Nigeria', 'Africa', 223800000, 923768),
             ('Egypt', 'Africa', 112700000, 1002450),
             ('Ethiopia', 'Africa', 126500000, 1104300),
             ('Central African Republic', 'Africa', 5700000, 622984),
             ('Democratic Republic of the Congo', 'Africa', 102300000, 2344858),
             ('Seychelles', 'Africa', 107000, 457),
             ('China', 'Asia', 1410700000, 9596961),
             ('India', 'Asia', 1428600000, 3287263),
             ('Japan', 'Asia', 124500000, 377975),
             ('Mongolia', 'Asia', 3400000, 1564116),
             ('Singapore', 'Asia', 5900000, 734),
             ('Bangladesh', 'Asia', 172900000, 147570),
             ('France', 'Europe', 68200000, 551695),
             ('Finland', 'Europe', 5600000, 338455),
             ('Germany', 'Europe', 84400000, 357588),
             ('Iceland', 'Europe', 390000, 103000),
             ('Monaco', 'Europe', 36000, 2.02),
             ('Spain', 'Europe', 48300000, 505990),
             ('United States', 'North America', 334900000, 9833520),
             ('Canada', 'North America', 40100000, 9984670),
             ('Mexico', 'North America', 128500000, 1964375),
             ('Saint Vincent and the Grenadines', 'North America', 104000, 389),
             ('Brazil', 'South America', 216400000, 8515767),
             ('Argentina', 'South America', 46700000, 2780400),
             ('Colombia', 'South America', 52100000, 1141748),
             ('Suriname', 'South America', 623000, 163820),
             ('Australia', 'Oceania', 26600000, 7692024),
             ('New Zealand', 'Oceania', 5200000, 268021),
             ('Fiji', 'Oceania', 936000, 18274),
             ('Nauru', 'Oceania', 12700,
              21)) AS v(name, continent, population, area_km2)
         JOIN continents ct ON ct.name = v.continent;

-- Each person is inserted with RETURNING so citizenships use the generated id.
-- This keeps homonyms apart: a name alone cannot identify a person.
WITH p AS (INSERT INTO people (full_name) VALUES ('John Smith') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('United States', 'Canada');

WITH p AS (INSERT INTO people (full_name) VALUES ('John Smith') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Australia');

INSERT INTO people (full_name)
VALUES ('John Smith');

WITH p AS (INSERT INTO people (full_name) VALUES ('Maria Garcia') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Spain', 'Mexico', 'Argentina');

WITH p AS (INSERT INTO people (full_name) VALUES ('Maria Garcia') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Mexico');

WITH p AS (INSERT INTO people (full_name) VALUES ('Wei Zhang') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('China');

WITH p AS (INSERT INTO people (full_name) VALUES ('Aiko Tanaka') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Japan');

WITH p AS (INSERT INTO people (full_name) VALUES ('Priya Sharma') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('India', 'Singapore');

WITH p AS (INSERT INTO people (full_name) VALUES ('Lars Virtanen') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Finland');

WITH p AS (INSERT INTO people (full_name) VALUES ('Amelie Dubois') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('France', 'Canada');

WITH p AS (INSERT INTO people (full_name) VALUES ('Hans Muller') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Germany');

WITH p
         AS (INSERT INTO people (full_name) VALUES ('Chinedu Okafor') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Nigeria', 'United States');

WITH p AS (INSERT INTO people (full_name) VALUES ('Ana Souza') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Brazil', 'Spain');

INSERT INTO people (full_name)
VALUES ('Liam O''Brien');

WITH p AS (INSERT INTO people (full_name) VALUES ('Sofia Rossi') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Argentina');

WITH p
         AS (INSERT INTO people (full_name) VALUES ('Mohamed Hassan') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Egypt');

WITH p AS (INSERT INTO people (full_name) VALUES ('Abebe Bekele') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Ethiopia');

WITH p AS (INSERT INTO people (full_name) VALUES ('Jack Wilson') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('New Zealand', 'Australia');

WITH p
         AS (INSERT INTO people (full_name) VALUES ('Isabella Martinez') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Colombia', 'United States');

WITH p
         AS (INSERT INTO people (full_name) VALUES ('Bat-Erdene Ganbold') RETURNING id)
INSERT
INTO citizenships (person_id, country_id)
SELECT p.id, c.id
FROM p
         CROSS JOIN countries c
WHERE c.name IN ('Mongolia');

-- Guard: a misspelled country name would silently insert no rows,
-- so the script fails loudly if the totals are not the expected ones.
DO
$$
    BEGIN
        IF (SELECT COUNT(*) FROM continents) <> 7 THEN
            RAISE EXCEPTION 'Expected 7 continents';
        END IF;
        IF (SELECT COUNT(*) FROM countries) <> 30 THEN
            RAISE EXCEPTION 'Expected 30 countries';
        END IF;
        IF (SELECT COUNT(*) FROM people) <> 20 THEN
            RAISE EXCEPTION 'Expected 20 people';
        END IF;
        IF (SELECT COUNT(*) FROM citizenships) <> 27 THEN
            RAISE EXCEPTION 'Expected 27 citizenships';
        END IF;
    END
$$;

COMMIT;