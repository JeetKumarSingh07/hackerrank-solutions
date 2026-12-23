-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/select-all-sql/problem?isFullScreen=true
-- Problem     Select All
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-23, 11:00 a.m.
-- Technique   select-all-columns
-- Time        O(N)
-- Space       O(N)
-- Insight     The query retrieves every attribute for every record present in the specified table by utilizing the wildcard operator.
-- Interview   Before: "How do I fetch all data from a table?" After: "Use the SELECT * syntax to retrieve all columns for every row, which operates in O(N) time complexity relative to the number of rows in the table."
-- Pitfalls    (1) Using the wildcard operator in production environments can lead to performance degradation when tables contain many columns or large data types.  (2) Failing to specify column names explicitly can cause application errors if the underlying table schema changes unexpectedly.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/SELECT * from CITY;
