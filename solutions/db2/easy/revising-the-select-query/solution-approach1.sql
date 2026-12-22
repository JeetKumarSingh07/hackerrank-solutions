-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/revising-the-select-query/problem?isFullScreen=true
-- Problem     Revising the Select Query I
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-23, 01:58 a.m.
-- Technique   select-where-clause-filtering
-- Time        O(N)
-- Space       O(N)
-- Insight     The query retrieves all columns for rows in the CITY table that satisfy both the population threshold and the specific country code criteria.
-- Interview   Before: "How would you filter rows based on multiple conditions?" After: "I use the WHERE clause with AND to enforce both the population > 100000 and CountryCode = 'USA' constraints, resulting in O(N) time complexity where N is the number of rows in the table."
-- Pitfalls    (1) Failing to use the correct comparison operator for the population threshold.  (2) Incorrectly specifying the CountryCode string literal without single quotes.  (3) Omitting the AND operator when combining multiple filter conditions.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
SELECT * from CITY where population > 100000 and CountryCode in ('USA');
-- select * from CITY where population > 100000 AND CountryCode in ('USA');
