-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-18/problem?isFullScreen=true
-- Problem     Weather Observation Station 18
-- Difficulty  Medium
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-25, 12:32 a.m.
-- Technique   aggregate-math-calculation
-- Time        O(N)
-- Space       O(1)
-- Insight     The Manhattan distance between two points (a, b) and (c, d) is calculated by summing the absolute differences of their respective coordinates.
-- Interview   Before: "How would you calculate the distance between two points defined by extreme values in a dataset?" After: "I use aggregate functions MIN and MAX to identify the coordinates in O(N) time, then apply the Manhattan distance formula and round the result to four decimal places."
-- Pitfalls    (1) Failing to use the ROUND function to meet the specific four decimal place requirement.  (2) Incorrectly applying the Euclidean distance formula instead of the Manhattan distance formula defined in the problem.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT round (ABS(MIN(LAT_N)-max(LAT_N)) + ABS(MIN(LONG_W)-MAX(LONG_W)) ,
4)
from station;
