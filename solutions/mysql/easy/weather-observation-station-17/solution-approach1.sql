-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-17/problem?isFullScreen=true
-- Problem     Weather Observation Station 17
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-24, 11:05 p.m.
-- Technique   filter-sort-limit-projection
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query identifies the record with the minimum latitude exceeding the specified threshold by sorting the filtered subset and selecting the first entry.
-- Interview   Before: "How would you find the longitude for the smallest latitude greater than 38.7780?" After: "I filter the rows where LAT_N > 38.7780, sort them by LAT_N in ascending order, and take the first result. This approach has O(N log N) time complexity due to the sorting operation."
-- Pitfalls    (1) Failing to use the LIMIT 1 clause results in returning all longitudes that satisfy the latitude condition.  (2) Incorrectly using DESC instead of ASC order when sorting by LAT_N will return the largest latitude instead of the smallest.  (3) Omitting the ROUND function will return the longitude with default precision instead of the required four decimal places.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select ROUND(LONG_W,4 )
from STATION where LAT_N > 38.7780
order by LAT_N asc
LIMIT 1;
--  SELECT ROUND(LONG_W, 4) FROM STATION WHERE LAT_N > 38.7780 ORDER BY LAT_N ASC LIMIT 1;
