-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/revising-aggregations-the-average-function/problem?isFullScreen=true
-- Problem     Revising Aggregations - Averages
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-23, 02:16 p.m.
-- Technique   aggregate-function-with-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query filters rows by the District column before calculating the arithmetic mean of the population values.
-- Interview   Before: "How would you calculate the average population for a specific district?" After: "I use the AVG aggregate function combined with a WHERE clause to filter by district, resulting in O(N) time complexity where N is the number of rows in the table."
-- Pitfalls    (1) Failing to use the correct string literal 'California' for the District filter.  (2) Assuming the AVG function handles NULL values by including them in the denominator, whereas SQL aggregate functions typically ignore NULLs.
-- ──────────────────────────────────────────────────

select avg(population) from City
where District = 'California';
