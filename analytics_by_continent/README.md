# Continent Revenue & Account Performance

A SQL query built with **CTEs** and **window functions** that evaluates revenue performance (overall, mobile, desktop, and share of total) alongside account, verified account, and session volume segmented by **continent**.

## What it does

The query answers: *"How do total and device-level revenues, share of total revenue, account counts, verified accounts, and session volumes break down across continents?"*

It's built in stages:

| Step (CTE) | Purpose |
|---|---|
| `revenue` | Aggregates `total_revenue`, `Revenue_from_Mobile`, and `Revenue_from_Desktop` by `continent` from `DA.session_params`, `DA.order`, `DA.product`, and `DA.session`. |
| `revenue_percent` | Calculates `percent_revenue_from_total` for each continent using `total_revenue / SUM(total_revenue) OVER() * 100`. |
| `countings` | Aggregates `Account_Count`, `Verified_Account` (`is_verified = 1`), and `Session_Count` by `continent` across `DA.account`, `DA.account_session`, `DA.session`, and `DA.session_params`. |

The final `SELECT` joins `revenue_percent` and `countings` on `continent` to return a unified continent-level summary.

## Tables used

- `DA.session_params` — session dimensions, incl. `continent` and `device`
- `DA.order` — order records linking sessions (`ga_session_id`) to products (`item_id`)
- `DA.product` — product catalog data, incl. `item_id` and `price`
- `DA.session` — session records (`ga_session_id`)
- `DA.account` — account records, incl. `is_verified`
- `DA.account_session` — bridge table linking accounts to sessions

## Output columns

| Column | Description |
|---|---|
| `continent` | Continent of the session |
| `total_revenue` | Total order revenue (`SUM(p.price)`) for this continent |
| `Revenue_from_Mobile` | Revenue from orders in sessions where `sp.device = 'mobile'` |
| `Revenue_from_Desktop` | Revenue from orders in sessions where `sp.device = 'desktop'` |
| `percent_revenue_from_total` | Continent's revenue share as a percentage of total revenue across all continents |
| `Account_Count` | Count of account records (`COUNT(a.id)`) associated with this continent |
| `Verified_Account` | Count of verified accounts (`a.is_verified = 1`) for this continent |
| `Session_Count` | Count of linked session IDs (`COUNT(acs.ga_Session_id)`) for this continent |

## Notes / assumptions

- `revenue` uses `INNER JOIN`s across `session_params`, `order`, `product`, and `session`, so only sessions with matching order and product records contribute to revenue metrics.
- `countings` starts from `DA.account` with a `LEFT JOIN` to `DA.account_session`, followed by `INNER JOIN`s to `DA.session` and `DA.session_params` — only accounts linked to sessions with a known continent appear in the result.
- Conditional aggregations for `Revenue_from_Mobile` and `Revenue_from_Desktop` do not specify an `ELSE 0` branch, so they return `NULL` when no matching device rows exist.
- `percent_revenue_from_total` is computed via a global window function (`SUM(total_revenue) OVER()`), reflecting each continent's share across the full `revenue` CTE output.

## How to use

Run directly against the `DA` schema. No parameters required — the query returns revenue, share of total revenue, and account/session counts broken down by continent.
