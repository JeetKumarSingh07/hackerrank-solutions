-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/revising-aggregations-the-count-function/problem?isFullScreen=true
-- Problem     Revising Aggregations - The Count Function
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-23, 01:55 p.m.
-- Technique   aggregate-count-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query filters rows based on the population threshold before applying the count aggregate function to the remaining result set.
-- Interview   Before: "How would you count rows meeting a specific condition?" After: "I use the COUNT function combined with a WHERE clause to filter the population, resulting in O(N) time complexity where N is the number of rows in the CITY table."
-- Pitfalls    (1) Using COUNT(column_name) instead of COUNT(*) may exclude rows where the specified column contains NULL values.  (2) Incorrectly placing the population condition in a HAVING clause instead of a WHERE clause, which would aggregate before filtering.
-- ──────────────────────────────────────────────────

select count(*) from city where Population > 100000;
