-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/the-blunder/problem?isFullScreen=true
-- Problem     The Blunder
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-23, 03:45 p.m.
-- Technique   string-replacement-aggregation
-- Time        O(N)
-- Space       O(1)
-- Insight     The query calculates the difference between the actual average salary and the average salary computed after removing all '0' characters from the string representation of each salary.
-- Interview   Before: "How would you calculate the difference between two averages where one involves a data transformation?" After: "I cast the salary to a string, replace '0' with an empty string, cast back to unsigned, and compute the difference of averages. This runs in O(N) time, where N is the number of employees."
-- Pitfalls    (1) Failing to cast the salary to a character type before applying the REPLACE function.  (2) Forgetting to cast the modified string back to an unsigned integer before calculating the average.  (3) Rounding the final result using ROUND instead of CEIL as required by the problem statement.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
--  SELECT actual from employees
 SELECT CEIL(AVG(Salary) - AVG(CAST(REPLACE(CAST(Salary AS CHAR), '0', '') AS UNSIGNED)))
FROM EMPLOYEES;
