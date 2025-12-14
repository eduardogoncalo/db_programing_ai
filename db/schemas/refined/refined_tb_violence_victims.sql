DROP TABLE IF EXISTS refined.tb_violence_victims;

create table refined.tb_violence_victims as
with violence_victims as (

    select
        unique_id
        ,case_number
        ,sex
        ,district
        ,ward
        ,beat
        ,month
        ,zip_code
        ,state_house_district
        ,state_senate_district
        ,latitude
        ,longitude
        ,homicide_victim_first_name
        ,homicide_victim_last_name
        ,homicide_victim_mi
        ,victimization_iucr_secondary
        ,date
        ,location
        , victim_first_name_clean
        , victim_last_name_clean
        , victim_mi_clean
        , to_char(to_timestamp("date", 'MM/DD/YYYY HH12:MI:SS AM'), 'YYYYMMDD') as yearmonthday_char
        , to_char(to_timestamp("date", 'MM/DD/YYYY HH12:MI:SS AM'), 'YYYYMM')    as yearmonth_char
        , to_char(to_timestamp("date", 'MM/DD/YYYY HH12:MI:SS AM'), 'YYYY')      as year_char
        , to_char(to_timestamp("date", 'MM/DD/YYYY HH12:MI:SS AM'), 'MM')        as month_char
        , to_char(to_timestamp("date", 'MM/DD/YYYY HH12:MI:SS AM'), 'DD')        as day_char
        , to_timestamp("date", 'MM/DD/YYYY HH12:MI:SS AM')::time                 as time_only
        , zip_code_clean
        , month_clean
        , latitude_clean
        , longitude_clean
        , sex_clean
        , imported_at
        , source_url

    from trusted.tb_violence_victims
)

select *
from violence_victims;