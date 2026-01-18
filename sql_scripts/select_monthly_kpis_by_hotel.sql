SELECT
CASE
    WHEN lead_time <= 30 THEN '1. Short (0-30 Days)'
    WHEN lead_time > 30 AND lead_time <= 120 THEN '2. Medium (31-120 Days)'
    ELSE '3. Long (121+ Days)'
END AS Lead_time_segment,
COUNT(*) as total_bookings,
ROUND((SUM(is_canceled) * 100.0 / COUNT(*))::numeric, 2) AS cancellation_rate_percent
FROM
bookings_cleaned
WHERE
hotel = 'City Hotel'
AND deposit_type != 'Non Refund'
GROUP BY
Lead_time_segment
ORDER BY
Lead_time_segment;