

DROP TABLE IF EXISTS mart.rides;

CREATE TABLE mart.rides AS
SELECT
    r.ride_id,
    r.requested_at,
    r.driver_id,
    d.driver_name,
    d.rating,
    pickup.zone_name AS pickup_zone,
    dropoff.zone_name AS dropoff_zone,
    r.distance_km,
    r.fare_amount
FROM staging.rides r
JOIN staging.drivers d
    ON r.driver_id = d.driver_id
JOIN staging.zones pickup
    ON r.pickup_zone_id = pickup.zone_id
JOIN staging.zones dropoff
    ON r.dropoff_zone_id = dropoff.zone_id;

