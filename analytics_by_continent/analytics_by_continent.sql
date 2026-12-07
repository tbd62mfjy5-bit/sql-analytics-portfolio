WITH revenue AS (
  SELECT
    sp.continent AS continent,
    SUM(p.price) AS total_revenue,
    SUM(CASE WHEN sp.device = 'mobile' THEN p.price END) AS Revenue_from_Mobile,
    SUM(CASE WHEN sp.device = 'desktop' THEN p.price END) AS Revenue_from_Desktop
  FROM DA.session_params sp
  JOIN DA.order o
    ON sp.ga_session_id = o.ga_session_id
  JOIN DA.product p
    ON o.item_id = p.item_id
  JOIN DA.session s
    ON sp.ga_session_id = s.ga_session_id
  GROUP BY continent
),

revenue_percent AS (
  SELECT
    continent,
    total_revenue,
    Revenue_from_Mobile,
    Revenue_from_Desktop,
    total_revenue / SUM(total_revenue) OVER () * 100 AS percent_revenue_from_total
  FROM revenue
),

countings AS (
  SELECT
    sp.continent AS continent,
    COUNT(a.id) AS Account_Count,
    COUNT(CASE WHEN a.is_verified = 1 THEN 1 END) AS Verified_Account,
    COUNT(acs.ga_session_id) AS Session_Count
  FROM DA.account a
  LEFT JOIN DA.account_session acs
    ON a.id = acs.account_id
  JOIN DA.session s
    ON acs.ga_session_id = s.ga_session_id
  JOIN DA.session_params sp
    ON s.ga_session_id = sp.ga_session_id
  GROUP BY sp.continent
)

SELECT
  countings.continent,
  total_revenue,
  Revenue_from_Mobile,
  Revenue_from_Desktop,
  percent_revenue_from_total,
  Account_Count,
  Verified_Account,
  Session_Count
FROM revenue_percent
JOIN countings
  ON revenue_percent.continent = countings.continent;
