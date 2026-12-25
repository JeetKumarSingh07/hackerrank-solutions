-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-20/problem?isFullScreen=true
-- Problem     Weather Observation Station 20
-- Difficulty  Medium
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-25, 07:09 p.m.
-- Technique   row-number-window-function
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query identifies the median by calculating the row number for each latitude and selecting the middle element(s) based on the total count.
-- Interview   Before: "How would you find the median without built-in functions?" After: "I used a window function to rank rows by latitude, then averaged the middle values. This approach runs in O(N log N) time due to sorting, which is efficient for finding the median in a dataset of size N."
-- Pitfalls    (1) Using FLOOR and CEIL on the count ensures the query correctly handles both odd and even total row counts.  (2) Failing to include the ORDER BY clause within the ROW_NUMBER function would result in an arbitrary and incorrect median calculation.
-- ──────────────────────────────────────────────────

WITH c1 AS (
    SELECT
        LAT_N,
        ROW_NUMBER() OVER (ORDER BY LAT_N) AS rn,
        COUNT(*) OVER () AS cnt
    FROM STATION
)
SELECT
    ROUND(AVG(LAT_N), 4) AS median_lat_n
FROM c1
WHERE rn IN (FLOOR((cnt + 1) / 2), CEIL((cnt + 1) / 2));
