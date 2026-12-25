-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-19/problem?isFullScreen=true
-- Problem     Weather Observation Station 19
-- Difficulty  Medium
-- Subdomain   Aggregation
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-25, 05:15 p.m.
-- Technique   aggregate-function-euclidean-distance
-- Time        O(N)
-- Space       O(1)
-- Insight     The query calculates the Euclidean distance between two points defined by the extreme values of latitude and longitude using standard SQL aggregate functions.
-- Interview   Before: "How would you calculate the distance between two points defined by dataset extremes?" After: "I use MIN and MAX to identify the coordinates, then apply the Euclidean distance formula with SQRT and POW. This runs in O(N) time as it requires a single scan of the STATION table."
-- Pitfalls    (1) Failing to use the ROUND function to exactly four decimal places as required by the problem statement.  (2) Incorrectly pairing the latitude and longitude extremes, as the problem defines P1 and P2 based on specific min/max pairings.
-- ──────────────────────────────────────────────────

SELECT ROUND(
  SQRT(
    POW(MAX(LAT_N) - MIN(LAT_N), 2) +
    POW(MAX(LONG_W) - MIN(LONG_W), 2)
  ),
  4
)
FROM STATION;
