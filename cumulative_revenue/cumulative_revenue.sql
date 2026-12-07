WITH actual_revenue AS (
  SELECT
    s.date,
    0 AS daily_predict_revenue,
    SUM(p.price) AS daily_actual_revenue
  FROM DA.product p
  JOIN DA.order o ON p.item_id = o.item_id
  JOIN DA.session s ON o.ga_session_id = s.ga_session_id
  GROUP BY s.date
),

predict_revenue AS (
  SELECT
    date,
    SUM(predict) AS daily_predict_revenue,
    0 AS daily_actual_revenue
  FROM DA.revenue_predict
  GROUP BY date
),

revenues AS (
  SELECT
    COALESCE(predict_revenue.date, actual_revenue.date) AS date,
    SUM(predict_revenue.daily_predict_revenue) AS daily_predict,
    SUM(actual_revenue.daily_actual_revenue) AS daily_actual
  FROM predict_revenue
  FULL OUTER JOIN actual_revenue
    ON predict_revenue.date = actual_revenue.date
  GROUP BY date
)

SELECT
  date,
  SAFE_DIVIDE(
    SUM(daily_actual) OVER (ORDER BY date),
    SUM(daily_predict) OVER (ORDER BY date)
  ) * 100 AS percent_done
FROM revenues
ORDER BY date;
