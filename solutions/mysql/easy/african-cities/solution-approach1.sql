-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/african-cities/problem?isFullScreen=true
-- Problem     African Cities
-- Difficulty  Easy
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-23, 01:14 p.m.
-- ──────────────────────────────────────────────────

select CITY.NAME from CITY INNER join COUNTRY
on CITY.COUNTRYCODE =COUNTRY.CODE
where country.Continent ='Africa';
