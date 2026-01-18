SELECT
hotel,
DATE_TRUNC('month', arrival_date)::date AS arrival_month,
COUNT(*) AS total_bookings,
ROUND(
    SUM(CASE WHEN is_canceled = 1 THEN 1.0 ELSE 0 END) / COUNT(*) * 100,
    2
) AS cancellation_rate_percent,
ROUND((AVG(adr)::numeric), 2) AS average_adr
FROM
bookings_cleaned
GROUP BY
hotel,
arrival_month
ORDER BY arrival_month ASC;