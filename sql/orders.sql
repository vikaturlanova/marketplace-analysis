SELECT
  order_id,
  user_id,
  order_date,
  product_name,
  quantity,
  unit_price,
  total_price,
  category_name,
  DATE_TRUNC('week', order_date)::date AS order_week,
  DATE_TRUNC('month', order_date)::date AS order_month
FROM pa_graduate.orders AS o
LEFT JOIN pa_graduate.product_dict AS pd USING (product_id)
WHERE DATE_TRUNC('year', order_date) = '2024-01-01'
ORDER BY order_date
LIMIT 100;
