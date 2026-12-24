-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-15/problem?isFullScreen=true
-- Problem     Weather Observation Station 15
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-24, 06:15 p.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
-- select round(max(LAT_N,4))  from station WHERE LAT_N = (select MAX (LAT_N) from STATION where LAT_N < 137.2345;


-- SELECT ROUND(LONG_W,4) FROM STATION WHERE LAT_N = ( SELECT MAX(LAT_N) FROM STATION WHERE LAT_N < 137.2345 );

select round (LONG_W ,4)
 from STATION 
 where LAT_N <137.2345
 order by LAT_N DESC limit 1;
