-- OTT Content & Viewer Analytics Project
-- SQL Analysis using Netflix Dataset

USE ott_analytics;

-- 1. Check total records
SELECT COUNT(*) AS total_titles
FROM netflix_titles;

-- 2. Count Movies and TV Shows
SELECT type, COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY type;

-- 3. Find titles released after 2020
SELECT title, type, release_year
FROM netflix_titles
WHERE release_year > 2020;

-- 4. Find titles released before 2010
SELECT title, type, release_year
FROM netflix_titles
WHERE release_year < 2010;

-- 5. Movies released after 2015
SELECT title, release_year
FROM netflix_titles
WHERE type = 'Movie'
AND release_year > 2015;

-- 6. Titles released between 2015 and 2020
SELECT title, release_year
FROM netflix_titles
WHERE release_year BETWEEN 2015 AND 2020;

-- 7. Show the 20 newest release years
SELECT title, type, release_year
FROM netflix_titles
ORDER BY release_year DESC
LIMIT 20;

-- 8. Show the 10 oldest release years
SELECT title, release_year
FROM netflix_titles
ORDER BY release_year ASC
LIMIT 10;

-- 9. Search titles containing Love
SELECT title, type
FROM netflix_titles
WHERE title LIKE '%Love%'
LIMIT 20;

-- 10. Find average movie runtime
SELECT AVG(duration_value) AS average_runtime
FROM netflix_titles
WHERE type = 'Movie'
AND duration_unit = 'min';

-- 11. Find the longest movie
SELECT MAX(duration_value) AS longest_movie_minutes
FROM netflix_titles
WHERE type = 'Movie'
AND duration_unit = 'min';

-- 12. Find the shortest movie
SELECT MIN(duration_value) AS shortest_movie_minutes
FROM netflix_titles
WHERE type = 'Movie'
AND duration_unit = 'min';

-- 13. Count movies
SELECT COUNT(*) AS total_movies
FROM netflix_titles
WHERE type = 'Movie';

-- 14. Calculate percentage of Movies and TV Shows
SELECT
    type,
    COUNT(*) AS total_titles,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM netflix_titles),
        2
    ) AS percentage
FROM netflix_titles
GROUP BY type;

-- 15. Content types with more than 3000 titles
SELECT type, COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY type
HAVING COUNT(*) > 3000;

-- 16. Content types with fewer than 3000 titles
SELECT type, COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY type
HAVING COUNT(*) < 3000;

-- 17. Release years with more than 100 titles
SELECT
    release_year,
    COUNT(*) AS total_titles
FROM netflix_titles
WHERE release_year >= 2015
GROUP BY release_year
HAVING COUNT(*) > 100
ORDER BY total_titles DESC;