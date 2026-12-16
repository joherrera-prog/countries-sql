-- Continent queries (Module 4 -> Querying Data with SQL)

-- 7. Count of countries for each continent.
--    LEFT JOIN keeps continents without countries.
--    COUNT(c.id) counts only matched rows; COUNT(*) would report 1 for Antarctica.
SELECT ct.name AS continent, COUNT(c.id) AS country_count
FROM continents ct
         LEFT JOIN countries c ON c.continent_id = ct.id
GROUP BY ct.id, ct.name
ORDER BY ct.name;

-- 8. Total area for each continent, sorted from biggest to smallest.
--    SUM over no rows is NULL, so COALESCE turns it into 0.
SELECT ct.name AS continent, COALESCE(SUM(c.area_km2), 0) AS total_area_km2
FROM continents ct
         LEFT JOIN countries c ON c.continent_id = ct.id
GROUP BY ct.id, ct.name
ORDER BY total_area_km2 DESC;

-- 9. Average population density per continent (mean of each country's density, as in query 3).
--    INNER JOIN: a continent without countries has no density to average.
SELECT ct.name                                  AS continent,
       ROUND(AVG(c.population / c.area_km2), 2) AS average_density
FROM continents ct
         JOIN countries c ON c.continent_id = ct.id
GROUP BY ct.id, ct.name
ORDER BY average_density DESC;

-- 10. For each continent, the country with the smallest area (continent, country, area).
--     RANK() numbers the countries inside each continent; ties share rank 1.
WITH ranked AS (SELECT ct.name                                                AS continent,
                       c.name                                                 AS country,
                       c.area_km2,
                       RANK()
                       OVER (PARTITION BY c.continent_id ORDER BY c.area_km2) AS area_rank
                FROM countries c
                         JOIN continents ct ON ct.id = c.continent_id)
SELECT continent, country, area_km2
FROM ranked
WHERE area_rank = 1
ORDER BY continent;

-- 11. Continents whose average country population is less than 20 million.
--     HAVING filters groups after aggregation; WHERE cannot use AVG.
SELECT ct.name AS continent, ROUND(AVG(c.population)) AS average_population
FROM continents ct
         JOIN countries c ON c.continent_id = ct.id
GROUP BY ct.id, ct.name
HAVING AVG(c.population) < 20000000;