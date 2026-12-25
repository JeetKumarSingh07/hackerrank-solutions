-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-19/problem?isFullScreen=true
-- Problem     Weather Observation Station 19
-- Difficulty  Medium
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-25, 02:17 p.m.
-- Technique   aggregate-math-functions
-- Time        O(N)
-- Space       O(1)
-- Insight     The query calculates the Euclidean distance between two points defined by the extreme values of latitude and longitude using the standard distance formula.
-- Interview   Before: "How would you calculate the distance between two points defined by dataset extremes?" After: "I use aggregate functions MIN and MAX to identify the coordinates, then apply the Euclidean distance formula with SQRT and ROUND. This approach runs in O(N) time complexity as it requires a single scan of the STATION table."
-- Pitfalls    (1) Failing to use the ROUND function to satisfy the requirement of displaying exactly 4 decimal digits.  (2) Incorrectly grouping the latitude and longitude differences within the SQRT function, violating the Euclidean distance formula.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT round(SQRT (((max(Lat_n)-min(Lat_n)) * (max(lat_n) - min(Lat_n))) + ((max(long_w)-min(long_w))*(max(long_w)-min(long_w)))),4) from station
