-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/asian-population/problem?isFullScreen=true
-- Problem     Population Census 
-- Difficulty  Easy
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-23, 12:57 p.m.
-- ──────────────────────────────────────────────────

SELECT sum(CITY.Population)  from CITY left join COUNTRY on City.CountryCode = Country.Code
where country.Continent ='Asia';
-- SELECT
--   Sum(City.Population)
-- FROM City
-- LEFT JOIN Country
-- ON City.CountryCode = Country.Code
-- WHERE Country.Continent = 'Asia';
