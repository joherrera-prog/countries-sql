-- People queries (Module 4 -> Querying Data with SQL)
-- "People in the People table" means rows we loaded, not countries.population.

-- 12. Person with the biggest number of citizenships (tie-safe).
WITH citizenship_counts AS (
    SELECT p.id, p.full_name, COUNT(cz.country_id) AS citizenship_count
    FROM people p
             LEFT JOIN citizenships cz ON cz.person_id = p.id
    GROUP BY p.id, p.full_name
)
SELECT id, full_name, citizenship_count
FROM citizenship_counts
WHERE citizenship_count = (SELECT MAX(citizenship_count) FROM citizenship_counts);

-- 13. All people who have no citizenship.
--     NOT EXISTS stops at the first match and is safe with NULLs (unlike NOT IN).
SELECT p.id, p.full_name
FROM people p
WHERE NOT EXISTS (
    SELECT 1 FROM citizenships cz WHERE cz.person_id = p.id
)
ORDER BY p.id;

-- 14. Country with the least people in the People table (tie-safe, includes zero).
--     LEFT JOIN + COUNT(column) so countries without citizens count as 0.
WITH people_per_country AS (
    SELECT c.id, c.name, COUNT(cz.person_id) AS people_count
    FROM countries c
             LEFT JOIN citizenships cz ON cz.country_id = c.id
    GROUP BY c.id, c.name
)
SELECT id, name, people_count
FROM people_per_country
WHERE people_count = (SELECT MIN(people_count) FROM people_per_country)
ORDER BY name;

-- 15. Continent with the most people in the People table (tie-safe).
--     COUNT(DISTINCT): a person with two citizenships in the same continent counts once.
WITH people_per_continent AS (
    SELECT ct.id, ct.name, COUNT(DISTINCT cz.person_id) AS people_count
    FROM continents ct
             LEFT JOIN countries c     ON c.continent_id = ct.id
             LEFT JOIN citizenships cz ON cz.country_id  = c.id
    GROUP BY ct.id, ct.name
)
SELECT name, people_count
FROM people_per_continent
WHERE people_count = (SELECT MAX(people_count) FROM people_per_continent);

-- 16. Pairs of people with the same name (2 ids and the name).
--     Self-join; p1.id < p2.id removes self-pairs (1,1) and mirrored pairs (2,1).
SELECT p1.id AS first_person_id, p2.id AS second_person_id, p1.full_name
FROM people p1
         JOIN people p2
              ON p2.full_name = p1.full_name
                  AND p1.id < p2.id
ORDER BY p1.full_name, p1.id, p2.id;