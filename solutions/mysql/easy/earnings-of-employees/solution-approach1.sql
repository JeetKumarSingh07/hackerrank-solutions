-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/earnings-of-employees/problem?isFullScreen=true
-- Problem     Top Earners
-- Difficulty  Easy
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-23, 07:57 p.m.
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
