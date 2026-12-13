-- Amazon Prime Cart Abandonment Project
-- SQL Queries
SELECT
    COUNT(*) AS total_sessions,
    SUM(CASE WHEN drop_off_stage = 'Success' THEN 1 ELSE 0 END) AS purchases
FROM cart_sessions;

SELECT
    drop_off_stage,
    COUNT(*) AS total_sessions
FROM cart_sessions
GROUP BY LOWER(TRIM(drop_off_stage));

SELECT
    Prime_Member_Status,
    COUNT(*) AS total_sessions,
    SUM(CASE WHEN drop_off_stage != 'Success' THEN 1 ELSE 0 END) AS abandoned_sessions
FROM cart_sessions
GROUP BY Prime_Member_Status;

SELECT
    traffic_source,
    COUNT(*) AS abandoned_sessions,
    SUM(Total_Cart_Value) AS revenue_at_risk
FROM cart_sessions
WHERE drop_off_stage != 'Success'
GROUP BY traffic_source;

SELECT
    Segment,
    COUNT(*) AS total_sessions
FROM cart_sessions
GROUP BY Segment
ORDER BY total_sessions DESC;
