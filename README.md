# SQL Analytics Portfolio

Collection of SQL queries focused on product, revenue, and marketing analytics (CTEs, window functions, cohort/funnel breakdowns, and multi-table joins).

## Projects

| Project | Description | Key SQL Techniques |
| :--- | :--- | :--- |
| **[Cumulative Revenue vs. Plan](./cumulative_revenue)** | Tracks daily cumulative actual revenue against planned revenue and calculates % of plan achieved. | `CTEs`, `FULL OUTER JOIN`, `COALESCE`, `SUM() OVER (ORDER BY ...)` |
| **[Top-Country Email Performance](./country_performance)** | Breaks down account and email-campaign engagement (sent, opened, visited) across top-10 countries. | Multi-stage `CTEs`, `DATE_ADD`, `UNION ALL` / schema alignment, `DISTINCT` counts |
| **[Analytics by Continent](./analytics_by_continent)** | Evaluates revenue and account activity segmented by continent. | `CTEs`, `JOINs`, conditional aggregations |
