-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-13/problem?isFullScreen=true
-- Problem     Weather Observation Station 13
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-24, 02:20 a.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT ROUND(SUM(LAT_N), 4) AS LAT_SUM FROM STATION
WHERE LAT_N BETWEEN 38.7880 AND 137.2345;
