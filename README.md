# 🎬 RSVP Movies – SQL Case Study

## Project Overview

RSVP Movies is an Indian film production company planning a global movie release in 2022.
This project analyses 3 years of IMDB movie data (2017–2019) using SQL to provide
data-driven recommendations on genre, directors, actors, and production partners for their
upcoming global project.

**Role:** Data Analyst  
**Tool:** MySQL  
**Dataset:** IMDB Movies Dataset (7,997 movies)

---

## Business Problem

RSVP Movies wants to make smart, data-backed decisions before investing in their global
project. As a data analyst, the goal is to analyse past movie performance and answer key
business questions using SQL.

---

## Database Structure

The database contains 6 tables:

| Table | Description |
|---|---|
| `movie` | Core movie details — title, year, country, language, income |
| `genre` | Genre mapping for each movie |
| `ratings` | Avg rating, total votes, median rating per movie |
| `names` | Details of directors and actors |
| `director_mapping` | Maps directors to movies |
| `role_mapping` | Maps actors/actresses to movies |

---

## Analysis Segments

### Segment 1 — Movie Overview
- Total movies in dataset: **7,997**
- Most releases: **2017 (3,052 movies)**
- Peak release month: **March (824 movies)**
- Most NULL values found in: `worldwide_gross_income` (3,724 NULLs — 46% missing)

### Segment 2 — Genre Analysis
- Top genres by volume: **Drama (4,285) → Comedy → Thriller**
- Top genres by superhits (avg_rating > 8): **Drama → Comedy → Action**
- Longest average duration: **Action (112 mins)**
- Single genre movies: **3,289**
- Key insight: Action has a higher superhit rate than Thriller despite lower total volume

### Segment 3 — Ratings Analysis
- Rating range: 1 to 10 | Votes range: 100 to 725,138
- Highest voted movie: **Avengers: Infinity War (725,138 votes)**
- Superhit movies (avg_rating >= 8): **300 out of 7,997 (3.75%)**
- Drama median rating: **6.78** with **27.1M total votes** — highest audience engagement

### Segment 4 — Directors, Actors & Production Houses
- Top directors (avg_rating > 8): **James Mangold, Joe Russo, Anthony Russo**
- Top actors (median_rating >= 8): **Mammootty, Mohanlal, Johnny Yong Bosch**
- Top actresses (median_rating >= 8): **Manju Warrier, Simi Chahal, Adinia Wirasti**
- Top production houses by votes: **Marvel Studios → Twentieth Century Fox → Warner Bros.**
- Top multilingual hit producers: **Lietuvos Kinostudija, The Archers**

---

## Final Recommendations to RSVP Movies

| Decision | Recommendation | Reason |
|---|---|---|
| **Genre** | Drama | Highest volume (4,285 movies) + highest audience engagement |
| **Release Month** | March | Peak release month across all 3 years |
| **Director** | James Mangold or Russo Brothers | Most superhits among all directors |
| **Male Lead** | Mammootty or Mohanlal | Top rated Indian actors, strong regional appeal |
| **Female Lead** | Manju Warrier | Highest superhit count among actresses |
| **Global Partner** | Marvel Studios | Highest total votes (2.65M) — strongest audience brand |
| **Multilingual Partner** | Lietuvos Kinostudija | Most multilingual superhits |

---

## Key SQL Concepts Used

- `GROUP BY` and aggregate functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`)
- `INNER JOIN` across multiple tables (2 and 3 table joins)
- `WHERE` vs `HAVING` for filtering
- `CASE WHEN` for conditional logic
- Subqueries
- `DISTINCT` for unique value counts
- Date functions (`MONTH()`)
- Window functions (`ROW_NUMBER() OVER`)
- `LIKE` for pattern matching
- `NULL` handling and data quality checks

---

## Files in This Repository

| File | Description |
|---|---|
| `IMDB_dataset_import_script.sql` | DDL script to create database and load data |
| `RSVP_Movies_Analysis_Ketan.sql` | Complete analysis queries with comments |
| `ERD.JPG` | Entity Relationship Diagram of the database |
| `Executive_Summary.pdf` | Final business recommendations summary |

---

## How to Run

1. Install MySQL and open MySQL Workbench
2. Run `IMDB_dataset_import_script.sql` to set up the database
3. Open `RSVP_Movies_Analysis_Ketan.sql` and run queries segment by segment
4. Review findings and recommendations at the end of each segment

---

## About

**Ketan Chavda** — Aspiring Data & Business Analyst  
📍 Mumbai | 🔗 [LinkedIn](https://www.linkedin.com/in/ketanchavda98/) | 💻 [GitHub](https://github.com/Ketan-Chavda)
