
DROP TABLE IF EXISTS mart.driver_leaderboard;

CREATE TABLE mart.driver_leaderboard AS
SELECT
    r.driver_name,
    v.vehicle_type,
    r.rating,
    COUNT(*) AS rides,
    ROUND(SUM(r.fare_amount), 2) AS revenue
FROM mart.rides r
JOIN staging.vehicles v
    ON r.driver_id = v.driver_id
GROUP BY
    r.driver_name,
    v.vehicle_type,
    r.rating
ORDER BY revenue DESC;
