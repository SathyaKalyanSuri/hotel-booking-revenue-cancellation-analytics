SELECT
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS cancelled_bookings,
    ROUND(AVG(is_canceled) * 100, 2) AS cancel_rate_pct,
    ROUND(SUM(potential_revenue), 2) AS potential_revenue,
    ROUND(SUM(actual_revenue), 2) AS actual_revenue,
    ROUND(SUM(lost_revenue), 2) AS lost_revenue
FROM hotel_bookings;

SELECT
    hotel,
    seasonality,
    COUNT(*) AS total_bookings,
    ROUND(AVG(is_canceled) * 100, 2) AS cancel_rate_pct,
    ROUND(AVG(adr), 2) AS avg_adr,
    ROUND(SUM(actual_revenue), 2) AS actual_revenue,
    ROUND(SUM(lost_revenue), 2) AS lost_revenue
FROM hotel_bookings
GROUP BY hotel, seasonality
ORDER BY hotel, actual_revenue DESC;

SELECT
    booking_window,
    COUNT(*) AS total_bookings,
    ROUND(AVG(is_canceled) * 100, 2) AS cancel_rate_pct,
    ROUND(SUM(lost_revenue), 2) AS lost_revenue
FROM hotel_bookings
GROUP BY booking_window
ORDER BY cancel_rate_pct DESC;

SELECT
    deposit_type,
    COUNT(*) AS total_bookings,
    ROUND(AVG(is_canceled) * 100, 2) AS cancel_rate_pct,
    ROUND(SUM(lost_revenue), 2) AS lost_revenue
FROM hotel_bookings
GROUP BY deposit_type
ORDER BY cancel_rate_pct DESC;

SELECT
    market_segment,
    distribution_channel,
    COUNT(*) AS total_bookings,
    ROUND(AVG(is_canceled) * 100, 2) AS cancel_rate_pct,
    ROUND(SUM(actual_revenue), 2) AS actual_revenue,
    ROUND(SUM(lost_revenue), 2) AS lost_revenue
FROM hotel_bookings
GROUP BY market_segment, distribution_channel
ORDER BY lost_revenue DESC;

SELECT
    customer_type,
    is_repeated_guest,
    COUNT(*) AS total_bookings,
    ROUND(AVG(is_canceled) * 100, 2) AS cancel_rate_pct,
    ROUND(AVG(potential_revenue), 2) AS avg_booking_value,
    ROUND(SUM(lost_revenue), 2) AS lost_revenue
FROM hotel_bookings
GROUP BY customer_type, is_repeated_guest
ORDER BY total_bookings DESC;

WITH country_losses AS (
    SELECT
        country,
        COUNT(*) AS total_bookings,
        ROUND(AVG(is_canceled) * 100, 2) AS cancel_rate_pct,
        ROUND(SUM(lost_revenue), 2) AS lost_revenue,
        DENSE_RANK() OVER (ORDER BY SUM(lost_revenue) DESC) AS loss_rank
    FROM hotel_bookings
    WHERE country != 'unknown'
    GROUP BY country
)
SELECT *
FROM country_losses
WHERE loss_rank <= 5;
