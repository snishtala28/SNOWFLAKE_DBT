{% macro get_season(x) %}

CASE WHEN MONTH(to_timestamp({{x}})) in ('12','1','2') then 'WINTER'
    WHEN MONTH(to_timestamp({{x}})) in ('3','4','5') THEN 'SPRING'
    WHEN MONTH(to_timestamp({{x}})) in ('6','7','8') THEN 'SUMMER'
    ELSE 'AUTUMN' end 

{% endmacro %}


{% macro day_type(x) %}


CASE WHEN DAYNAME(to_timestamp({{x}})) in ('Sat','Sun') THEN 'WEEKEND'
    ELSE 'BUSINESSDAY'
    END

{% endmacro %}