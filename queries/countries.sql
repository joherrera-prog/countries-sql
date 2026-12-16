-- Countries queries (Module 4 -> Querying Data with SQL)
-- Density = population / area_km2. area_km2 is NUMERIC, so the division is never an integer division.

-- 1. Country with the biggest population (id and name).
--    Compared against MAX instead of LIMIT 1 so ties are not hidden.
SELECT id, name
FROM countries
WHERE population = (SELECT MAX(population) FROM countries);

-- 2. Top 10 countries with the lowest population density (names).
SELECT name
FROM countries
ORDER BY population / area_km2
LIMIT 10;

-- 3. Countries with population density higher than the average density across all countries.
--    "Average across all countries" = mean of each country's density,
--    not total population / total area.
SELECT name, ROUND(population / area_km2, 2) AS density
FROM countries
WHERE population / area_km2 > (SELECT AVG(population / area_km2) FROM countries)
ORDER BY density DESC;

-- 4. Country with the longest name (all of them in case of a tie).
SELECT name, LENGTH(name) AS name_length
FROM countries
WHERE LENGTH(name) = (SELECT MAX(LENGTH(name)) FROM countries);

-- 5. All countries with a name containing the letter "F", sorted alphabetically.
--    ILIKE is case-insensitive: it matches "France" and also "Central African Republic".
SELECT name
FROM countries
WHERE name ILIKE '%f%'
ORDER BY name;

-- 6. Country with the population closest to the average population of all countries.
--    Tie-safe: every country at the minimum distance is returned.
WITH average AS (SELECT AVG(population) AS population FROM countries)
SELECT c.id, c.name, c.population
FROM countries c
         CROSS JOIN average a
WHERE ABS(c.population - a.population) =
      (SELECT MIN(ABS(population - a.population)) FROM countries);


