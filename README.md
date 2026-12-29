# SQL Advent Calendar 2025 🎄

My SQLite solutions for the Interview Master SQL Advent Calendar 2025. This was a 24-day challenge progressing from core filtering and joins to window functions, CTEs, and multi-step aggregations.

## SQL Skills Covered

- **Window Functions:** `ROW_NUMBER()`, `RANK()`, `NTILE(4)` for quartile bucketing, `LAG()` for day-over-day comparisons, and running totals with `SUM() OVER (ORDER BY ...)`.
- **CTEs and Subqueries:** Multi-step queries using `WITH` clauses and derived tables.
- **Joins and Set Operations:** `INNER JOIN`, `LEFT JOIN`, `CROSS JOIN`, four-table joins, joining CTEs back to base tables, and `UNION ALL`.
- **Aggregations and Filtering:** `GROUP BY`, `HAVING`, `COUNT(DISTINCT ...)`, and conditional aggregation using `COUNT(CASE WHEN ...)`.
- **Data Cleaning and Dates:** `COALESCE`, `CAST`, `CASE WHEN`, string formatting (`UPPER`, `LOWER`, `SUBSTR`, `||`), and SQLite date arithmetic (`DATE(..., '+14 days')`).

## Highlighted Solutions

- **Day 3 (Top Prank per Target):** Ranked rows with tie-breaking logic using `ROW_NUMBER()`, partitioned by target and ordered by score and timestamp.
- **Day 6 (Ski Resort Snowfall Quartiles):** Combined a CTE aggregation with `NTILE(4)` to group resorts into quartiles by annual snowfall.
- **Day 15 (Daily Mischief Tracker):** Used `LAG()` to calculate day-over-day changes in mischief scores.
- **Day 18 (12 Days of Data Progress):** Used a CTE with `MIN` and `MAX` dates joined back to the base table to compare each subject's first and last quiz scores.
- **Day 24 (New Year Goals Analysis):** Paired conditional aggregation inside a CTE with a second-level `AVG()` to compare completed goals across user types.

## Dialect

- SQLite


Learn more at [interviewmaster.ai/advent](https://www.interviewmaster.ai/advent)
