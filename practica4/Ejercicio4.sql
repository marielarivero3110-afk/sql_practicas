-- Práctica 4: ejercicios 1, 2 y 3 (SQLite, base de datos de películas)

-- Ejercicio 1: película con el presupuesto más alto
SELECT title, budget, revenue, release_date, vote_average
FROM movies
WHERE budget IS NOT NULL
ORDER BY budget DESC
LIMIT 1;

-- Ejercicio 2: número de películas por calificación
WITH clasif_view AS (
    SELECT
        CASE
            WHEN vote_average < 5 THEN 'mala'
            WHEN vote_average < 7 THEN 'regular'
            ELSE 'buena'
        END AS calificacion
    FROM movies
)
SELECT calificacion, COUNT(*) AS cantidad_peliculas
FROM clasif_view
GROUP BY calificacion
ORDER BY cantidad_peliculas DESC;

-- Ejercicio 3: películas con votación superior al promedio de su idioma
WITH promedio_idioma AS (
    SELECT original_language, AVG(vote_average) AS promedio_votos
    FROM movies
    GROUP BY original_language
)
SELECT m.title, m.original_language, m.vote_average, p.promedio_votos
FROM movies m
INNER JOIN promedio_idioma p
    ON m.original_language = p.original_language
WHERE m.vote_average > p.promedio_votos
ORDER BY m.vote_average DESC;
