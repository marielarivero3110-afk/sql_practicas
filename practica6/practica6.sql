
-- Ejercicio 1
SELECT name, population
FROM country
WHERE continent = 'Europe'
ORDER BY population DESC;

-- Ejercicio 2 
SELECT DISTINCT region
FROM country
WHERE continent = 'Africa'
ORDER BY region;

-- Ejercicio 3
SELECT title, runtime, vote_average
FROM movies
WHERE runtime BETWEEN 90 AND 100      -- BETWEEN incluye los extremos
  AND vote_average > 8
ORDER BY runtime DESC, title ASC;

-- Ejercicio 4 
SELECT title, original_language, budget
FROM movies
WHERE original_language NOT IN ('en', 'fr', 'es')
  AND budget > 50000000
ORDER BY budget DESC;

-- Ejercicio 5
SELECT operator, fatalities, location
FROM crash
WHERE operator LIKE 'Air%'            -- % = cualquier texto detrás
  AND fatalities >= 100
ORDER BY fatalities DESC;

-- Ejercicio 6
SELECT name, continent
FROM country
WHERE continent = 'Oceania'
  AND indepyear IS NULL               -- con NULL se usa IS, no =
ORDER BY name;

-- Ejercicio 7 
SELECT UPPER(title) || ' (' || SUBSTR(release_date, 1, 4) || ')' AS ficha,
       vote_average
FROM movies
WHERE title LIKE 'The Lord of the Rings%'
   OR title LIKE 'The Hobbit%'
ORDER BY release_date;

-- Ejercicio 8 
SELECT SUBSTR(datecrash, 7, 4) AS anio,
       COUNT(*) AS accidentes,
       SUM(fatalities) AS muertos
FROM crash
GROUP BY SUBSTR(datecrash, 7, 4)
HAVING COUNT(*) >= 80
ORDER BY accidentes DESC;

-- Ejercicio 9 
SELECT countrycode,
       COUNT(*) AS ciudades,
       SUM(population) AS poblacion_total
FROM city
GROUP BY countrycode
HAVING COUNT(*) > 100
ORDER BY ciudades DESC;

-- Ejercicio 10
SELECT ci.name AS ciudad, co.name AS pais, ci.population
FROM city ci
INNER JOIN country co ON ci.countrycode = co.code
WHERE ci.population > 8000000
ORDER BY ci.population DESC;

-- Ejercicio 11 
WITH clasif AS (
    SELECT CASE
               WHEN runtime < 90 THEN 'Corta'
               WHEN runtime <= 120 THEN 'Normal'
               ELSE 'Larga'
           END AS tipo
    FROM movies
    WHERE runtime IS NOT NULL
)
SELECT tipo, COUNT(*) AS cantidad
FROM clasif
GROUP BY tipo
ORDER BY cantidad DESC;

-- Ejercicio 12 
SELECT COUNT(*) AS accidentes,
       COUNT(flight_number) AS con_vuelo,
       COUNT(*) - COUNT(flight_number) AS sin_vuelo
FROM crash;

-- Ejercicio 13
SELECT language, COUNT(*) AS paises
FROM countrylanguage
WHERE isofficial = 'T'                -- WHERE filtra filas
GROUP BY language
HAVING COUNT(*) >= 5                  -- HAVING filtra grupos
ORDER BY paises DESC, language;

-- Ejercicio 14 (world) | 38 filas
SELECT name, population
FROM country
WHERE population > (SELECT AVG(population) FROM country)
ORDER BY population DESC;

-- Ejercicio 15
WITH media AS (
    SELECT continent, ROUND(AVG(lifeexpectancy), 1) AS esperanza_media
    FROM country
    GROUP BY continent
)
SELECT c.name, c.continent, c.lifeexpectancy, m.esperanza_media
FROM country c
INNER JOIN media m ON c.continent = m.continent
WHERE c.continent = 'Africa'
  AND c.lifeexpectancy > m.esperanza_media
ORDER BY c.lifeexpectancy DESC;

-- Ejercicio 16 
WITH ciudades AS (
    SELECT countrycode, COUNT(*) AS num_ciudades
    FROM city
    GROUP BY countrycode
),
idiomas AS (
    SELECT countrycode, COUNT(*) AS num_idiomas
    FROM countrylanguage
    GROUP BY countrycode
)
SELECT c.name, ci.num_ciudades, i.num_idiomas
FROM country c
INNER JOIN ciudades ci ON c.code = ci.countrycode
INNER JOIN idiomas i ON c.code = i.countrycode
WHERE c.continent = 'South America'
ORDER BY ci.num_ciudades DESC;

-- Ejercicio 17 
SELECT categoria, COUNT(*) AS accidentes
FROM (
    SELECT CASE
               WHEN aboard IS NULL OR aboard = 0 THEN 'Sin datos'
               WHEN fatalities = aboard THEN 'Sin supervivientes'
               ELSE 'Con supervivientes'
           END AS categoria
    FROM crash
) AS t
GROUP BY categoria
ORDER BY accidentes DESC;

-- Ejercicio 18
SELECT operator,
       COUNT(*) AS accidentes,
       ROUND(AVG(fatalities), 1) AS media_muertos
FROM crash
WHERE operator IS NOT NULL
GROUP BY operator
HAVING COUNT(*) >= 30
ORDER BY media_muertos DESC;

-- Ejercicio 19 
SELECT original_language,
       COUNT(*) AS peliculas,
       ROUND(AVG(vote_average), 2) AS nota
FROM movies
GROUP BY original_language
HAVING COUNT(*) >= 20
   AND AVG(vote_average) > (SELECT AVG(vote_average) FROM movies)
ORDER BY nota DESC;

-- Ejercicio 20 
SELECT original_language, AVG(vote_average) AS media
FROM movies
WHERE runtime IS NOT NULL AND runtime > 0
GROUP BY original_language
HAVING AVG(vote_average) > 6 AND COUNT(*) >= 20
ORDER BY media DESC;