WITH daily_weather as (

    select 
    date(time) as daily_weather ,
    weather,temp,pressure,humidity,clouds
     from {{ source('demo', 'weather') }} limit 10
),

daily_weather_agg as (

    select 
    daily_weather,weather,round(avg(temp),2) as average_temp,
    round(avg(pressure),2) as average_pressure,round(avg(humidity),2) as average_humidity,round(avg(clouds),2) as average_clouds
from daily_weather
     group by daily_weather,weather

qualify row_number() over (partition by DAILY_WEATHER order by count(weather) desc) = 1

)

select * from daily_weather_agg