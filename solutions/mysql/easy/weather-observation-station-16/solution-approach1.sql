-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-16/problem?isFullScreen=true
-- Problem     Weather Observation Station 16
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-24, 10:37 p.m.
-- Technique   min-aggregation-with-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query filters the dataset for values exceeding the threshold and computes the minimum of the remaining set before rounding to four decimal places.
-- Interview   Before: "How would you find the smallest value above a threshold?" After: "I filter the rows using a WHERE clause and apply the MIN aggregate function, resulting in O(N) time complexity to scan the table for the smallest LAT_N greater than 38.7780."
-- Pitfalls    (1) Failing to use the ROUND function results in incorrect precision for the output.  (2) Using an incorrect comparison operator like >= instead of > violates the requirement to find values strictly greater than 38.7780.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT round(min(LAT_N),4)
from STATION where LAT_N > 38.7780;
