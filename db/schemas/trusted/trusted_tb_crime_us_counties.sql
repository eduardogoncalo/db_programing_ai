DROP TABLE IF EXISTS trusted.tb_crime_us_counties;

create table trusted.tb_crime_us_counties as

with 
    crime_counties as (
select
      lower(county) as county
    , lower(agency) as agency
    , year
    , min(lower(region)) as region
    , sum(murder) as murder
    , sum(rape) as rape
    , sum(robbery) as robbery
    , sum(aggravated_assault) as aggravated_assault
    , sum(burglary) as burglary
    , sum(larceny) as larceny
    , sum(motor_vehicle_theft) as motor_vehicle_theft
from raw.tb_crime_us_counties
group by 
    year
    , agency
    , county
)
select *
from crime_counties