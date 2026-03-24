select
    date(pickup_datetime)         as trip_date,
    count(trip_id)                as total_trips,
    round(avg(fare_amount), 2)    as avg_fare,
    round(avg(tip_amount), 2)     as avg_tip,
    round(avg(tip_percentage), 2) as avg_tip_percentage
from {{ ref('stg_taxi_trips') }}
group by date(pickup_datetime)
order by trip_date
