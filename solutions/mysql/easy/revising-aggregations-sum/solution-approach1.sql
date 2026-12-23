-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/revising-aggregations-sum/problem?isFullScreen=true
-- Problem     Revising Aggregations - The Sum Function
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-23, 01:58 p.m.
-- Technique   aggregate-sum-with-filter
-- Time        O(N)
-- Space       O(1)
-- Insight     The query filters rows by the District column and computes the sum of the Population column for all matching records.
-- Interview   Before: "How would you calculate the total population for a specific district?" After: "I would use the SUM aggregate function combined with a WHERE clause to filter by district, resulting in O(N) time complexity as the database performs a linear scan of the table."
-- Pitfalls    (1) Failing to use the exact string literal 'California' as specified in the problem statement.  (2) Assuming the SUM function handles NULL values by treating them as zero, which is standard behavior in SQL.
-- ──────────────────────────────────────────────────

select sum(population) from CITY where District = 'California';
