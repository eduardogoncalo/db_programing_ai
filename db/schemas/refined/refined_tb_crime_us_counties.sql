DROP TABLE IF EXISTS refined.tb_crime_us_counties;

create table refined.tb_crime_us_counties as

with agency_county as (
    select distinct agency, county
    from raw.tb_crime_us_counties
),
years as (
    select generate_series(1990, 2024) as year
),
full_grid as (
    select
        lower(ac.county) as county,
        lower(ac.agency) as agency,
        y.year
    from agency_county ac
    cross join years y
),
filled as (
    select
        fg.county,
        fg.agency,
        fg.year,
        coalesce(c.region, '') as region,
        coalesce(c.murder, 0) as murder,
        coalesce(c.rape, 0) as rape,
        coalesce(c.robbery, 0) as robbery,
        coalesce(c.aggravated_assault, 0) as aggravated_assault,
        coalesce(c.burglary, 0) as burglary,
        coalesce(c.larceny, 0) as larceny,
        coalesce(c.motor_vehicle_theft, 0) as motor_vehicle_theft
    from full_grid fg
    left join raw.tb_crime_us_counties c
        on lower(c.agency) = fg.agency
        and lower(c.county) = fg.county
        and c.year = fg.year
)
select *
from filled
order by agency, county, year;
