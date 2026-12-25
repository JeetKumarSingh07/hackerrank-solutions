-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-19/problem?isFullScreen=true
-- Problem     Weather Observation Station 19
-- Difficulty  Medium
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-25, 02:17 p.m.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT round(SQRT (((max(Lat_n)-min(Lat_n)) * (max(lat_n) - min(Lat_n))) + ((max(long_w)-min(long_w))*(max(long_w)-min(long_w)))),4) from station
