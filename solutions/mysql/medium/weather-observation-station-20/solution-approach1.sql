-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-20/problem?isFullScreen=true
-- Problem     Weather Observation Station 20
-- Difficulty  Medium
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-25, 07:09 p.m.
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
