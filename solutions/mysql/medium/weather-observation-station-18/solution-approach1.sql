-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-18/problem?isFullScreen=true
-- Problem     Weather Observation Station 18
-- Difficulty  Medium
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-25, 12:32 a.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT round (ABS(MIN(LAT_N)-max(LAT_N)) + ABS(MIN(LONG_W)-MAX(LONG_W)) ,
4)
from station;
