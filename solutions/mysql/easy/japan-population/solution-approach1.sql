-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/japan-population/problem?isFullScreen=true
-- Problem     Japan Population
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-23, 02:29 p.m.
-- Technique   aggregate-sum-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query filters the city table by the countrycode column using the equality operator and computes the sum of the population column for all matching rows.
-- Interview   Before: "How would you calculate the total population of a specific country?" After: "I use the SUM aggregate function combined with a WHERE clause to filter by the country code, resulting in O(N) time complexity where N is the number of rows in the table."
-- Pitfalls    (1) Failing to use the exact string literal 'JPN' as specified in the problem statement.  (2) Using an incorrect column name for the country code or population field.
-- ──────────────────────────────────────────────────

select sum(population) from city where  countrycode = 'JPN';
