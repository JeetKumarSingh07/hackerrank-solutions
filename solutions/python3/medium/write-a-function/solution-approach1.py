# ──────────────────────────────────────────────────
# Link        https://www.hackerrank.com/challenges/write-a-function/problem?isFullScreen=true
# Problem     Write a function
# Difficulty  Medium
# Subdomain   Introduction
# Platform    HackerRank
# Language    python3
# Status      Accepted
# Submitted   2026-11-04, 11:16 p.m.
# Technique   boolean-logic-expression
# Time        O(1)
# Space       O(1)
# Insight     The function evaluates the Gregorian leap year conditions by combining divisibility rules into a single boolean expression that prioritizes the 400-year exception over the 100-year rule.
# Interview   Before: "I would use nested if-statements to check each condition sequentially." After: "I can simplify this to a single O(1) boolean expression, ensuring the 400-year rule correctly overrides the 100-year exclusion for years like 2000."
# Pitfalls    (1) Incorrectly ordering the logical operators, which would fail to prioritize the 400-year exception over the 100-year rule.  (2) Forgetting that years divisible by 100 are not leap years unless they are also divisible by 400.
# ──────────────────────────────────────────────────

def is_leap(year):
    leap = False
    
def is_leap(year):
    return year % 4 == 0 and (year % 100 != 0 or year % 400 == 0)

