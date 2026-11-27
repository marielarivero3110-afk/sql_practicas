SELECT name FROM sqlite_master WHERE type = 'table';
PRAGMA table_info(movies);

SELECT * FROM movies LIMIT 5;


--1
SELECT id, title, popularity, vote_average, release_date, production_countries
FROM movies
WHERE production_countries LIKE '%United States of America%';

--2
SELECT id, title, popularity, vote_average, vote_count
FROM movies
WHERE production_countries LIKE '%United States of America%' 
AND vote_average >= 5;
-- cuando lo intento ordenar por DESC me da error

--3
SELECT release_date, LENGTH(release_date) FROM movies LIMIT 10;
SELECT id, title, popularity, vote_average, release_date, production_countries
FROM movies
-- no se indica la hora en la bbdd
WHERE production_countries LIKE '%Japan%'; 

--4
SELECT id, title, release_date, popularity, vote_average, production_countries
FROM movies
WHERE production_countries LIKE '%Japan%' OR production_countries LIKE '%China%' OR production_companies LIKE '%India%' OR production_countries LIKE '%Korea%';

--5

SELECT production_countries, spoken_languages, title
ADD COLUMN NombreFinal 
FROM movies