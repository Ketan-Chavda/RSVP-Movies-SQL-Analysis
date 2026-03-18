-- ============================================================
-- RSVP MOVIES – SQL CASE STUDY
-- Analyst  : Ketan Chavda
-- Tool     : MySQL
-- Dataset  : IMDB Movies (2017–2019) | 7,997 movies
-- Goal     : Help RSVP Movies plan a data-driven global release
-- ============================================================

USE imdb;

-- ============================================================
-- SEGMENT 1: MOVIE OVERVIEW
-- Understanding the size, distribution and quality of the data
-- ============================================================

-- Q1: How many movies are in the dataset?
SELECT COUNT(*) AS total_movies
FROM movie;
-- RESULT : 7,997 movies
-- INSIGHT: Large dataset spanning 3 years — sufficient for reliable trend analysis.

-- ---------------------------------------------------------------

-- Q2: How many movies were released each year?
SELECT year, COUNT(*) AS number_of_movies
FROM movie
GROUP BY year
ORDER BY year;
-- RESULT : 2017 → 3,052 | 2018 → 2,944 | 2019 → 2,001
-- INSIGHT: Clear declining trend year-on-year. 2019 data may be incomplete
--          as it represents a smaller window. 2017 is the most data-rich year.

-- ---------------------------------------------------------------

-- Q3: How many movies were released each month?
SELECT MONTH(date_published) AS month_num,
       COUNT(*) AS number_of_movies
FROM movie
WHERE date_published IS NOT NULL
GROUP BY month_num
ORDER BY month_num;
-- RESULT : March (Month 3) has the highest releases — 824 movies
-- RECOMMENDATION: RSVP should target a MARCH release for maximum market activity.

-- ---------------------------------------------------------------

-- Q4: How many NULL values are in the movie table? (Data Quality Check)
SELECT
    COUNT(*) - COUNT(title)                AS title_nulls,
    COUNT(*) - COUNT(year)                 AS year_nulls,
    COUNT(*) - COUNT(date_published)       AS date_nulls,
    COUNT(*) - COUNT(duration)             AS duration_nulls,
    COUNT(*) - COUNT(country)              AS country_nulls,
    COUNT(*) - COUNT(languages)            AS languages_nulls,
    COUNT(*) - COUNT(worlwide_gross_income) AS income_nulls,
    COUNT(*) - COUNT(production_company)   AS production_nulls
FROM movie;
-- RESULT : worldwide_gross_income has the most NULLs — 3,724 (46% missing)
-- INSIGHT: Revenue data is unreliable for analysis. Any income-based conclusions
--          should be treated as directional only, not definitive.

-- ---------------------------------------------------------------

-- Q5: How many unique countries are in the dataset?
SELECT COUNT(DISTINCT country) AS unique_countries
FROM movie;
-- RESULT : 986 unique values
-- INSIGHT: High count due to data quality issue — many rows store multiple
--          countries as comma-separated strings (e.g. "USA, UK"), inflating count.

-- ---------------------------------------------------------------

-- Q6: How many movies are single country vs multi-country productions?
SELECT
    CASE
        WHEN country LIKE '%,%' THEN 'Multi-Country'
        ELSE 'Single Country'
    END AS production_type,
    COUNT(*) AS number_of_movies
FROM movie
WHERE country IS NOT NULL
GROUP BY production_type;
-- RESULT : Single Country → 6,422 (80%) | Multi-Country → 1,555 (20%)
-- INSIGHT: Most movies are single-country productions. Multi-country co-productions
--          are still significant at 20% — relevant for RSVP's global strategy.


-- ============================================================
-- SEGMENT 2: GENRE ANALYSIS
-- Identifying the best genre for RSVP's next project
-- ============================================================

-- Q7: How many movies belong to each genre?
SELECT genre,
       COUNT(movie_id) AS number_of_movies
FROM genre
GROUP BY genre
ORDER BY number_of_movies DESC;
-- RESULT : Drama (4,285) → Comedy (2,412) → Thriller (1,484)
-- RECOMMENDATION: RSVP should produce a DRAMA film — it dominates all genres
--                 by a significant margin.

-- ---------------------------------------------------------------

-- Q8: What is the average duration of movies in each genre?
SELECT genre,
       ROUND(AVG(duration), 2) AS avg_duration
FROM genre g
INNER JOIN movie m ON g.movie_id = m.id
GROUP BY genre
ORDER BY avg_duration DESC;
-- RESULT : Action has the longest average duration at ~112 mins
-- INSIGHT: Drama runs around 106 mins on average — well within commercial range.

-- ---------------------------------------------------------------

-- Q9: Which genre had the highest number of movies produced in 2019?
SELECT genre,
       COUNT(m.id) AS number_of_movies
FROM genre g
INNER JOIN movie m ON g.movie_id = m.id
WHERE year = 2019
GROUP BY genre
ORDER BY number_of_movies DESC
LIMIT 1;
-- RESULT : Drama — 1,078 movies in 2019 alone
-- INSIGHT: Drama dominates consistently across all years, not just overall.
--          This reinforces the genre recommendation strongly.

-- ---------------------------------------------------------------

-- Q10: How many movies had only ONE genre?
SELECT COUNT(*) AS single_genre_movies
FROM (
    SELECT movie_id
    FROM genre
    GROUP BY movie_id
    HAVING COUNT(genre) = 1
) AS single_genre;
-- RESULT : 3,289 movies were single-genre productions
-- INSIGHT: Over 40% of movies are single-genre. Drama as a pure genre
--          has a massive dedicated audience base.


-- ============================================================
-- SEGMENT 3: RATINGS ANALYSIS
-- Finding what makes a superhit and understanding audience engagement
-- ============================================================

-- Q11: What is the min/max range of ratings and votes?
SELECT
    MIN(avg_rating)    AS min_avg_rating,
    MAX(avg_rating)    AS max_avg_rating,
    MIN(total_votes)   AS min_total_votes,
    MAX(total_votes)   AS max_total_votes,
    MIN(median_rating) AS min_median_rating,
    MAX(median_rating) AS max_median_rating
FROM ratings;
-- RESULT : Avg rating 1–10 | Votes 100–725,138 | Median rating 1–10
-- INSIGHT: Massive variance in votes (100 vs 725K) means ratings from
--          low-vote movies are less reliable. Sample size matters.

-- ---------------------------------------------------------------

-- Q12: Which movie got the highest number of votes?
SELECT m.title,
       r.total_votes
FROM movie m
INNER JOIN ratings r ON m.id = r.movie_id
ORDER BY r.total_votes DESC
LIMIT 1;
-- RESULT : Avengers: Infinity War — 725,138 votes
-- INSIGHT: Dataset includes major Hollywood productions. Global audience
--          reach is achievable — RSVP's global ambition is well-supported.

-- ---------------------------------------------------------------

-- Q13: How many movies have an average rating >= 8? (Superhit threshold)
SELECT COUNT(*) AS high_rated_movies
FROM ratings
WHERE avg_rating >= 8;
-- RESULT : 300 out of 7,997 movies (only 3.75%)
-- INSIGHT: Making a superhit is genuinely rare. RSVP needs to make smart
--          decisions on every front — genre, director, cast, and partner.

-- ---------------------------------------------------------------

-- Q14: Genre-wise breakdown of superhit movies (avg_rating >= 8)
SELECT g.genre,
       COUNT(g.movie_id) AS superhit_movies
FROM genre g
INNER JOIN ratings r ON g.movie_id = r.movie_id
WHERE r.avg_rating >= 8
GROUP BY g.genre
ORDER BY superhit_movies DESC;
-- RESULT : Drama → Comedy → Action (top 3 superhit genres)
-- KEY INSIGHT: Thriller ranks 3rd overall in volume but Action ranks 3rd
--              in superhits — Action has a HIGHER HIT RATE than Thriller.
--              Drama still leads in both volume AND superhits.

-- ---------------------------------------------------------------

-- Q15: Median rating and total votes for Drama genre
SELECT g.genre,
       ROUND(AVG(r.median_rating), 2) AS avg_median_rating,
       SUM(r.total_votes)             AS total_votes
FROM genre g
INNER JOIN ratings r ON g.movie_id = r.movie_id
WHERE g.genre = 'Drama'
GROUP BY g.genre;
-- RESULT : Median rating 6.78 | Total votes 27,170,125
-- INSIGHT: Drama attracts the highest total audience engagement (27M+ votes).
--          High volume + massive engagement = safest genre choice for RSVP.


-- ============================================================
-- SEGMENT 4: DIRECTORS, ACTORS & PRODUCTION HOUSES
-- Identifying who RSVP should hire and partner with
-- ============================================================

-- Q16: Top 3 directors by number of movies with avg_rating > 8
SELECT n.name          AS director_name,
       COUNT(dm.movie_id) AS number_of_movies
FROM director_mapping dm
INNER JOIN names n    ON dm.name_id  = n.id
INNER JOIN ratings r  ON dm.movie_id = r.movie_id
WHERE r.avg_rating > 8
GROUP BY n.name
ORDER BY number_of_movies DESC
LIMIT 3;
-- RESULT : James Mangold (2) | Joe Russo (2) | Anthony Russo (2)
-- RECOMMENDATION: RSVP should approach JAMES MANGOLD (Logan, Ford v Ferrari)
--                 or the RUSSO BROTHERS (Avengers) to direct their global film.

-- ---------------------------------------------------------------

-- Q17: Top 3 actors by superhit movies (median_rating >= 8)
SELECT n.name             AS actor_name,
       COUNT(rm.movie_id) AS superhit_movies
FROM role_mapping rm
INNER JOIN names n   ON rm.name_id  = n.id
INNER JOIN ratings r ON rm.movie_id = r.movie_id
WHERE r.median_rating >= 8
  AND rm.category = 'actor'
GROUP BY n.name
ORDER BY superhit_movies DESC
LIMIT 3;
-- RESULT : Mammootty | Mohanlal | Johnny Yong Bosch
-- RECOMMENDATION: Cast MAMMOOTTY or MOHANLAL for the male lead.
--                 Both are Malayalam superstars with proven superhit track records
--                 and massive Indian audience appeal — ideal for a global film
--                 with strong Indian connect.

-- ---------------------------------------------------------------

-- Q18: Top 3 actresses by superhit movies (median_rating >= 8)
SELECT n.name             AS actress_name,
       COUNT(rm.movie_id) AS superhit_movies
FROM role_mapping rm
INNER JOIN names n   ON rm.name_id  = n.id
INNER JOIN ratings r ON rm.movie_id = r.movie_id
WHERE r.median_rating >= 8
  AND rm.category = 'actress'
GROUP BY n.name
ORDER BY superhit_movies DESC
LIMIT 3;
-- RESULT : Manju Warrier | Simi Chahal | Adinia Wirasti
-- RECOMMENDATION: Cast MANJU WARRIER for the female lead.
--                 Highest superhit count among all actresses in the dataset.

-- ---------------------------------------------------------------

-- Q19: Top 3 production houses by total audience votes received
SELECT m.production_company,
       SUM(r.total_votes) AS total_votes
FROM movie m
INNER JOIN ratings r ON m.id = r.movie_id
WHERE m.production_company IS NOT NULL
GROUP BY m.production_company
ORDER BY total_votes DESC
LIMIT 3;
-- RESULT : Marvel Studios (2,656,967) | Twentieth Century Fox (2,411,163)
--          | Warner Bros. (2,396,057)
-- RECOMMENDATION: Partner with MARVEL STUDIOS for global distribution.
--                 Highest audience engagement by a clear margin.
--                 Twentieth Century Fox and Warner Bros. are strong alternatives.

-- ---------------------------------------------------------------

-- Q20: Top production houses for hit multilingual movies (Window Function)
SELECT m.production_company,
       COUNT(m.id) AS movie_count,
       ROW_NUMBER() OVER (ORDER BY COUNT(m.id) DESC) AS prod_company_rank
FROM movie m
INNER JOIN ratings r ON m.id = r.movie_id
WHERE r.avg_rating > 8
  AND m.languages LIKE '%,%'
  AND m.production_company IS NOT NULL
GROUP BY m.production_company
ORDER BY movie_count DESC
LIMIT 2;
-- RESULT : Lietuvos Kinostudija (2) | The Archers (1)
-- INSIGHT: For multilingual superhits specifically, smaller specialised studios
--          lead. RSVP could explore partnerships with these studios for
--          regional language versions of their global release.


-- ============================================================
-- FINAL RECOMMENDATIONS SUMMARY
-- ============================================================
-- 1. RELEASE MONTH   : March — peak release activity across all 3 years
-- 2. GENRE           : Drama — highest volume (4,285) + highest engagement
-- 3. DIRECTOR        : James Mangold or Russo Brothers — most superhits
-- 4. MALE LEAD       : Mammootty or Mohanlal — top rated Indian actors
-- 5. FEMALE LEAD     : Manju Warrier — highest superhit count among actresses
-- 6. GLOBAL PARTNER  : Marvel Studios — 2.65M votes, strongest brand globally
-- 7. MULTILINGUAL    : Lietuvos Kinostudija — top multilingual superhit producer
-- ============================================================
