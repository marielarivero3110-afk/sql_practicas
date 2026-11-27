SELECT name FROM sqlite_master WHERE type = 'table';
PRAGMA table_info(movies);
--1
SELECT title, revenue, budget FROM movies WHERE revenue <= budget
;
--2
SELECT title 
FROM movies WHERE title LIKE '%Terminator%' OR title LIKE '%TERMINATOR%'
;
--3
SELECT title, runtime, vote_average FROM movies WHERE runtime > 120 ;
--4
SELECT * FROM movies LIMIT 1000;

SELECT title, status, budget FROM movies WHERE status = 'Not Released' ;
--5
SELECT title, vote_average, overview 
FROM movies 
WHERE vote_average > 7 
AND title 
LIKE '%god%' OR title LIKE '%God%' OR title LIKE '%GOD%';
--6
SELECT title, vote_count, vote_average, release_date
FROM movies 
WHERE vote_count > 1000
AND vote_average < 5;
--7
SELECT title, popularity, release_date, vote_average
FROM movies 
WHERE popularity > 100
AND title LIKE '%Aliens%' OR title LIKE '%ALIENS%' OR title LIKE '%aliens%';
--8
SELECT title, vote_average, release_date
FROM movies 
WHERE release_date < '1980-01-01';
--9
SELECT title, LENGTH (tagline) AS tagline_length, popularity, tagline
FROM movies 
WHERE LENGTH(tagline) > 100;
--10
SELECT title, release_date, runtime, vote_average
FROM movies
WHERE runtime > 0 AND runtime <= 60;
