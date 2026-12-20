with CTE as (
    select 
    to_timestamp(started_at) AS STARTED_AT,
    date(to_timestamp(started_at)) as date_started_at,
    hour(to_timestamp(started_at)) as hour_started_at,
    CASE WHEN DAYNAME(to_timestamp(started_at)) in ('Sat','Sun') THEN 'WEEKEND'
    ELSE 'BUSINESSDAY'
    END as day_type,
    CASE WHEN MONTH(to_timestamp(started_at)) in ('12','1','2') then 'WINTER'
    WHEN MONTH(to_timestamp(started_at)) in ('3','4','5') THEN 'SPRING'
    WHEN MONTH(to_timestamp(started_at)) in ('6','7','8') THEN 'SUMMER'
    ELSE 'AUTUMN' end as STATION_OF_YEAR
     from {{ source('demo', 'bike') }}
where started_at != 'started_at'
)
select * from CTE