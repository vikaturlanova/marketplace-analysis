SELECT
  event_id,
  user_id,
  timestamp AS event_date,
  event_type,
  event_params->>'os' AS os,
  event_params->>'device' AS device,
  product_name,
DATE_TRUNC('week', timestamp)::date AS event_week,
DATE_TRUNC('month', timestamp)::date AS event_month
FROM pa_graduate.events AS e
LEFT JOIN pa_graduate.product_dict AS pd USING (product_id)
WHERE DATE_TRUNC('year', timestamp) = '2024-01-01'
ORDER BY timestamp
LIMIT 100;
