SELECT
  user_id,
  registration_date,
  user_params->>'age' AS age,
  user_params->>'gender' AS gender,
  user_params->>'region' AS region,
  user_params->>'buyer_segment' AS buyer_segment,
  user_params->>'acq_channel' AS acq_channel,
  DATE_TRUNC('week', registration_date)::date AS cohort_week,
  DATE_TRUNC('month', registration_date)::date AS cohort_month
FROM pa_graduate.users
WHERE DATE_TRUNC('year', registration_date) = '2024-01-01'
ORDER BY registration_date
LIMIT 100;
