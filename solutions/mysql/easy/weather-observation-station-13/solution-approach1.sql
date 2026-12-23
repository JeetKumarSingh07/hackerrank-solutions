-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-13/problem?isFullScreen=true
-- Problem     Weather Observation Station 13
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-24, 02:20 a.m.
-- Technique   aggregate-sum-with-range-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query calculates the sum of all LAT_N values within the specified inclusive range and rounds the result to four decimal places.
-- Interview   Before: "How would you sum values within a range and format the output?" After: "I used the SUM aggregate function combined with a BETWEEN clause to filter the data, then applied ROUND to meet the four-decimal requirement, resulting in O(N) time complexity."
-- Pitfalls    (1) Using BETWEEN includes the boundary values 38.7880 and 137.2345, which may conflict if the problem strictly requires exclusive bounds.  (2) Rounding the final sum instead of individual values can lead to precision differences depending on the database engine's floating-point handling.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT ROUND(SUM(LAT_N), 4) AS LAT_SUM FROM STATION
WHERE LAT_N BETWEEN 38.7880 AND 137.2345;
