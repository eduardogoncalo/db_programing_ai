DROP TABLE IF EXISTS refined.tb_crime_los_angeles;

CREATE TABLE refined.tb_crime_los_angeles AS
WITH 

crime_la AS (

    SELECT        
        dr_no
        , date_rptd
        , date_occ
        , time_occ
        , time_fixed
        , hour_occ
        , minute_occ
        , area
        , area_name
        , rpt_dist_no
        , part_1_2
        , crm_cd
        , crm_cd_desc
        , mocodes
        , vict_age
        , vict_sex
        , vict_descent_cd
        , vict_descent_desc
        , premis_cd
        , premis_desc
        , weapon_used_cd
        , weapon_desc
        , status
        , status_desc
        , crm_cd_1
        , crm_cd_2
        , crm_cd_3
        , crm_cd_4
        , location
        , cross_street
        , lat
        , lon
        , EXTRACT(YEAR FROM date_occ) AS occ_year
        , EXTRACT(MONTH FROM date_occ) AS occ_month
        , EXTRACT(DAY FROM date_occ) AS occ_day
        , TO_CHAR(date_occ, 'Day') AS occ_weekday
        , case
            when hour_occ between 0 and 5 then 'Early Morning'
            when hour_occ between 6 and 11 then 'Morning'
            when hour_occ between 12 and 17 then 'Afternoon'
            when hour_occ between 18 and 23 then 'Night'
        END AS period_day_desc
        , case 
                when status_desc = 'Invest Cont' then 1
            else 0
        end as flg_is_case_open
    from trusted.tb_crime_los_angeles
    where  
        date_rptd < '2024-03-01'
)
select *
from crime_la