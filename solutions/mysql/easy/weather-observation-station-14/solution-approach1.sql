-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-14/problem?isFullScreen=true
-- Problem     Weather Observation Station 14
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-24, 04:06 p.m.
-- Technique   aggregate-max-with-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query filters the dataset for values strictly less than the threshold before calculating the maximum and rounding the result to four decimal places.
-- Interview   Before: "I would sort the entire table and take the top value." After: "Using the aggregate MAX function with a WHERE clause is more efficient, achieving O(N) time complexity while correctly handling the strict inequality constraint and rounding requirement."
-- Pitfalls    (1) Using less than or equal to instead of the strict less than operator specified in the problem.  (2) Rounding the result before finding the maximum, which could lead to incorrect values due to precision loss.  (3) Failing to account for the specific decimal precision requirement of four places.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT ROUND(MAX(LAT_N),4) FROM STATION WHERE LAT_N < 137.2345
