DROP TABLE IF EXISTS trusted.tb_violence_victims;

create table trusted.tb_violence_victims as
with base as (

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
        , trim(homicide_victim_first_name) as victim_first_name_clean
        , trim(homicide_victim_last_name) as victim_last_name_clean
        , trim(homicide_victim_mi) as victim_mi_clean
        , case 
            when trim("zip_code"::text) ~ '^[0-9]+$' then trim("zip_code"::text)::int
            else null
        end as zip_code_clean
        , case 
             when trim("month"::text) ~ '^[0-9]+$' then trim("month"::text)::int
            else null
        end as month_clean
        , case 
            when "latitude" between -90 and 90 then "latitude" 
            else null 
        end as latitude_clean
        , case 
            when "longitude" between -180 and 180 then "longitude" 
            else null 
        end as longitude_clean
        , case 
            when "sex" in ('M','F') then "sex"
            else 'unknown'
        end as sex_clean
        , now() as imported_at
        , 'https://data.cityofchicago.org/api/views/gumc-mgzr/rows.csv?accessType=DOWNLOAD' as source_url

    from raw.tb_violence_victims
    where
        1 = 1
        and "unique_id" is not null

)

select *
from base;