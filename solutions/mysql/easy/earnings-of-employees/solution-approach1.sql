-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/earnings-of-employees/problem?isFullScreen=true
-- Problem     Top Earners
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-23, 07:57 p.m.
-- Technique   group-by-aggregation-limit
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query calculates total earnings per employee, groups identical earnings to count occurrences, and selects the highest value by sorting in descending order.
-- Interview   Before: "How would you find the top earner and their count?" After: "I group by the product of salary and months, then sort descending to extract the maximum. This runs in O(N log N) time due to sorting, effectively identifying the maximum earnings and the count of employees achieving it."
-- Pitfalls    (1) Failing to group by the calculated expression results in an invalid SQL query.  (2) Using an incorrect sort order will return the minimum earnings instead of the maximum.  (3) Omitting the limit clause returns all earnings levels rather than just the top earner.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
select salary * months , count(*) from Employee
group by salary * months
ORDER by salary * months DESC  
limit 1 ;


-- SELECT months*salary AS earning, COUNT(*)
-- FROM EMPLOYEE
-- GROUP BY earni
-- ORDER BY earning DESC
-- LIMIT 1;
