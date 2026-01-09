--Netflix Data Analysis--
CREATE DATABASE netflix_analytics;
GO
USE netflix_analytics;
GO

--DATA UNDERSTANDING--
CREATE TABLE dbo.netflix_titles (
    show_id        VARCHAR(20) PRIMARY KEY,
    type           VARCHAR(20),
    title          VARCHAR(300),
    director       VARCHAR(300),
    cast           VARCHAR(1000),
    country        VARCHAR(200),
    date_added     DATE,
    release_year   INT,
    rating         VARCHAR(20),
    duration       VARCHAR(50),
    listed_in      VARCHAR(300),
    description    VARCHAR(1000)
);
GO

SELECT TOP 10 *
FROM netflix_titles;


SELECT COUNT(*) AS total_rows
FROM netflix_titles;

--DATA CLEANING--
SELECT
    COUNT(*) AS total_rows,
    COUNT(director) AS director_not_null,
    COUNT(country) AS country_not_null,
    COUNT(date_added) AS date_added_not_null
FROM netflix_titles;

--EXPLORATORY DATA ANALYSIS (EDA)

SELECT
    type,
    COUNT(*) AS total_content
FROM netflix_titles
GROUP BY type;

--Content by country
SELECT
    country,
    COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY country
ORDER BY total_titles DESC;

--Content added per year
SELECT
    YEAR(date_added) AS year_added,
    COUNT(*) AS total_added
FROM netflix_titles
GROUP BY YEAR(date_added)
ORDER BY year_added;

--WINDOW FUNCTION – RANK
--Top 5 years with most content

SELECT
    year_added,
    total_added,
    RANK() OVER (ORDER BY total_added DESC) AS year_rank
FROM (
    SELECT
        YEAR(date_added) AS year_added,
        COUNT(*) AS total_added
    FROM netflix_titles
    GROUP BY YEAR(date_added)
) t;

--Movie vs TV growth year-wise

SELECT
    YEAR(date_added) AS year_added,
    type,
    COUNT(*) AS total_titles,
    RANK() OVER (
        PARTITION BY type
        ORDER BY COUNT(*) DESC
    ) AS rank_within_type
FROM netflix_titles
GROUP BY YEAR(date_added), type;

--Countries with more than 100 titles

WITH CountryStats AS (
    SELECT
        country,
        COUNT(*) AS total_titles
    FROM netflix_titles
    GROUP BY country
)
SELECT *
FROM CountryStats
WHERE total_titles > 100
ORDER BY total_titles DESC;

--Find Drama content
SELECT
    title,
    type,
    country,
    listed_in
FROM netflix_titles
WHERE listed_in LIKE '%Drama%';


--Find Indian Movies only
SELECT *
FROM netflix_titles
WHERE country = 'India'
AND type = 'Movie';

--Content added in last 5 years
SELECT *
FROM netflix_titles
WHERE YEAR(date_added) >= YEAR(GETDATE()) - 5;

--Netflix Content Summary Dashboard QuerySELECT
 SELECT
    country,
    type,
    COUNT(*) AS total_titles,
    AVG(release_year) AS avg_release_year,
    MIN(release_year) AS oldest_content,
    MAX(release_year) AS newest_content
FROM netflix_titles
GROUP BY country, type
HAVING COUNT(*) > 50
ORDER BY total_titles DESC;

 --Ranking content volume by country
 SELECT
    country,
    COUNT(*) AS total_titles,
    DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) AS country_rank
FROM netflix_titles
GROUP BY country;

--Thank youu -- 

















