-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/african-cities/problem?isFullScreen=true
-- Problem     African Cities
-- Difficulty  Easy
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-23, 01:14 p.m.
-- Technique   inner-join-filter
-- Time        O(N + M)
-- Space       O(N + M)
-- Insight     The query performs an inner join on the matching country code columns to filter city records by the continent attribute.
-- Interview   Before: "How would you retrieve data across two related tables?" After: "I use an INNER JOIN on the foreign key relationship to combine the tables, then apply a WHERE clause to filter by continent, resulting in O(N + M) time complexity."
-- Pitfalls    (1) Failing to specify the join condition leads to a Cartesian product.  (2) Using the wrong column names for the join condition causes a syntax error.  (3) Omitting the table prefix for ambiguous column names like NAME results in an ambiguous column error.
-- ──────────────────────────────────────────────────

select CITY.NAME from CITY INNER join COUNTRY
on CITY.COUNTRYCODE =COUNTRY.CODE
where country.Continent ='Africa';
