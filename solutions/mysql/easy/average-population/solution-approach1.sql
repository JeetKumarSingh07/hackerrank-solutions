-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/average-population/problem?isFullScreen=true
-- Problem     Average Population
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-23, 02:18 p.m.
-- Technique   aggregate-floor-function
-- Time        O(N)
-- Space       O(1)
-- Insight     The query calculates the arithmetic mean of the population column and applies the floor function to truncate the result to the nearest integer.
-- Interview   Before: "How do I calculate the average and round down?" After: "Use the AVG() aggregate function wrapped in FLOOR() to compute the mean and truncate the decimal, resulting in O(N) time complexity where N is the number of rows in the CITY table."
-- Pitfalls    (1) Using ROUND() instead of FLOOR() will incorrectly round to the nearest integer rather than rounding down.  (2) Applying the aggregate function to the wrong column will result in an incorrect population average.
-- ──────────────────────────────────────────────────

SELECT floor(avg(population)) from city
