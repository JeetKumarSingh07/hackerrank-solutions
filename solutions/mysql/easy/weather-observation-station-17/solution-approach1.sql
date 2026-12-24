-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-17/problem?isFullScreen=true
-- Problem     Weather Observation Station 17
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-25, 12:24 a.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select ROUND(LONG_W,4 )
from STATION where LAT_N > 38.7780
order by LAT_N asc
LIMIT 1;
--  SELECT ROUND(LONG_W, 4) FROM STATION WHERE LAT_N > 38.7780 ORDER BY LAT_N ASC LIMIT 1;
