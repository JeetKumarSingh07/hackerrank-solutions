# ──────────────────────────────────────────────────
# Link        https://www.hackerrank.com/challenges/python-print/problem?isFullScreen=true
# Problem     Print Function
# Difficulty  Easy
# Subdomain   Introduction
# Platform    HackerRank
# Language    python3
# Status      Accepted
# Submitted   2026-11-07, 12:45 p.m.
# Technique   range-loop-end-parameter
# Time        O(n)
# Space       O(1)
# Insight     The implementation iterates from one to n inclusive, printing each integer sequentially without a trailing newline by overriding the default end parameter.
# Interview   Before: "How would you print a sequence of numbers as a single string without using string concatenation?" After: "By using the print function's end parameter set to an empty string, we achieve O(n) time complexity while avoiding string methods, effectively handling the n constraint."
# Pitfalls    (1) Using the default print end parameter adds a newline character after every integer, violating the requirement to print as a single string.  (2) Using range(n) instead of range(1, n + 1) causes the loop to terminate at n-1, missing the final integer required by the problem statement.
# ──────────────────────────────────────────────────

if __name__ == '__main__':
    n = int(input())
    for i in range(1,n+1):
        print(i,end='')
