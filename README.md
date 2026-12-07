# SQL Analytics Portfolio

A collection of SQL queries focused on revenue tracking, marketing & email funnel engagement, and geographic/device performance analysis using the `DA` analytics schema.

## Projects

| Project | Description | Key SQL Techniques |
| :--- | :--- | :--- |
| **[Cumulative Revenue vs. Plan](./cumulative_revenue)** | Tracks running cumulative actual revenue against cumulative predicted revenue per day and computes `% of plan achieved` (`percent_done`). | `CTEs`, `FULL OUTER JOIN`, `COALESCE`, running `SUM() OVER (ORDER BY date)` |
| **[Top-Country Email Performance](./country_performance)** | Builds a day-by-country breakdown of active accounts and email campaign activity (`sent`, `opened`, `visited`) for top-10 markets by accounts or sent emails. | Multi-stage `CTEs`, `DATE_ADD`, `UNION ALL` + schema alignment, `SUM() OVER (PARTITION BY country)`, `DENSE_RANK()` |
| **[Continent Revenue & Account Performance](./analytics_by_continent)** | Evaluates total, mobile, and desktop revenue, share of total revenue, and account, verified account, and session counts across continents. | `CTEs`, `INNER` & `LEFT JOIN`s, conditional `CASE` aggregations, global window `SUM() OVER()` |

## Repository Structure

Each project has its own folder containing a standalone `.sql` script and a `README.md` with business context, CTE breakdown, output columns, and assumptions:

- `cumulative_revenue/` — `cumulative_revenue.sql` and `README.md`
- `country_performance/` — `country_performance_email_metrics.sql` and `README.md`
- `analytics_by_continent/` — `analytics_by_continent.sql` and `README.md`
