-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/asian-population/problem?isFullScreen=true
-- Problem     Population Census 
-- Difficulty  Easy
-- Subdomain   Basic Join
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-23, 12:57 p.m.
-- Technique   left-join-aggregation
-- Time        O(N + M)
-- Space       O(N + M)
-- Insight     The query performs an inner-join equivalent by filtering the left-joined result set on the non-null continent attribute.
-- Interview   Before: "How would you aggregate population data across related tables?" After: "I use a JOIN on the foreign key and filter by the continent attribute, resulting in O(N+M) time complexity where N and M are the row counts of the tables."
-- Pitfalls    (1) Using a LEFT JOIN instead of an INNER JOIN can include cities with no matching country, though the WHERE clause effectively filters these out.  (2) Case sensitivity of the string literal 'Asia' may cause zero results if the database collation is case-sensitive.
-- ──────────────────────────────────────────────────

SELECT sum(CITY.Population)  from CITY left join COUNTRY on City.CountryCode = Country.Code
where country.Continent ='Asia';
-- SELECT
--   Sum(City.Population)
-- FROM City
-- LEFT JOIN Country
-- ON City.CountryCode = Country.Code
-- WHERE Country.Continent = 'Asia';
