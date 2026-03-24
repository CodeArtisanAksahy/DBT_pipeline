select
    trip_id,
    pickup_datetime,
    dropoff_datetime,
    passenger_count,
    trip_distance,
    fare_amount,
    tip_amount,
    total_amount,
    round(tip_amount / nullif(fare_amount, 0) * 100, 2) as tip_percentage
from {{ source('main', 'taxi_trips') }}
