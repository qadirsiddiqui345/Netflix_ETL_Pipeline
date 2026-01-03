CREATE DATABASE NetflixDB;
GO


SELECT TOP 10 * FROM netflix_raw;



--NETFLIX BRONZE LAYER (Uncleaned)
SELECT *
INTO netflix_bronze
FROM netflix_raw;

SELECT TOP 10 * FROM netflix_bronze;


-- NETFLIX SILVER LAYER(Cleaned/Standardized)
SELECT
    show_id,
    type,
    title,
    ISNULL(director, 'Unknown') AS director,
    ISNULL(cast, 'Unknown') AS cast,
    ISNULL(country, 'Unknown') AS country,
    TRY_CAST(date_added AS DATE) AS date_added,
    TRY_CAST(release_year AS INT) AS release_year,
    rating,
    ISNULL(duration, 'Unknown') AS duration,
    ISNULL(listed_in, 'Unknown') AS listed_in,
    ISNULL(description, 'No description') AS description
INTO netflix_silver
FROM netflix_bronze;

SELECT TOP 10 * FROM netflix_silver;

--NETFLIX GOLD LAYER(Business Ready)

-- Count shows by type
SELECT 
    type,
    COUNT(*) AS count
INTO gold_shows_by_type
FROM netflix_silver
GROUP BY type;

--Top 10 Directors
SELECT TOP 10
    director,
    COUNT(*) AS num_shows
INTO gold_top_directors
FROM netflix_silver
WHERE director IS NOT NULL
GROUP BY director
ORDER BY num_shows DESC;

--Top 10 Countries
SELECT TOP 10
    country,
    COUNT(*) AS num_shows
INTO gold_top_countries
FROM netflix_silver
GROUP BY country
ORDER BY num_shows DESC;

SELECT * FROM gold_shows_by_type;
SELECT * FROM gold_top_directors;
SELECT * FROM gold_top_countries;