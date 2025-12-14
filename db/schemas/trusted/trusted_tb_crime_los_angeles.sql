DROP TABLE IF EXISTS trusted.tb_crime_los_angeles;

CREATE TABLE trusted.tb_crime_los_angeles AS
WITH base AS (

    SELECT
        dr_no,
        date_rptd ,
        date_occ ,
        time_occ,
        LPAD(time_occ::TEXT, 4, '0') AS time_fixed,
        SUBSTRING(LPAD(time_occ::TEXT, 4, '0') FROM 1 FOR 2)::INT AS hour_occ,
        SUBSTRING(LPAD(time_occ::TEXT, 4, '0') FROM 3 FOR 2)::INT AS minute_occ,
        area,
        area_name,
        rpt_dist_no,
        part_1_2,
        crm_cd,
        crm_cd_desc,
        COALESCE(mocodes, 'UNKNOWN') AS mocodes,
        CAST(vict_age AS BIGINT) AS vict_age,
        case 
            when vict_sex='M' then 'Masculine'
            when vict_sex='F' then 'Feminine'
            else 'UNKNOWN'
        end as vict_sex,
        COALESCE(vict_descent, 'X') AS vict_descent_cd,
        CASE 
            COALESCE(vict_descent, 'X')
                WHEN 'A' THEN 'Other Asian'
                WHEN 'B' THEN 'Black'
                WHEN 'C' THEN 'Chinese'
                WHEN 'D' THEN 'Cambodian'
                WHEN 'F' THEN 'Filipino'
                WHEN 'G' THEN 'Guamanian'
                WHEN 'H' THEN 'Hispanic/Latin/Mexican'
                WHEN 'I' THEN 'American Indian/Alaskan Native'
                WHEN 'J' THEN 'Japanese'
                WHEN 'K' THEN 'Korean'
                WHEN 'L' THEN 'Laotian'
                WHEN 'O' THEN 'Other'
                WHEN 'P' THEN 'Pacific Islander'
                WHEN 'S' THEN 'Samoan'
                WHEN 'U' THEN 'Hawaiian'
                WHEN 'V' THEN 'Vietnamese'
                WHEN 'W' THEN 'White'
                WHEN 'X' THEN 'Unknown'
                WHEN 'Z' THEN 'Asian Indian'
                ELSE 'Unknown' 
        END AS vict_descent_desc,
        COALESCE(premis_cd, 0.0) AS premis_cd,
        COALESCE(premis_desc, 'UNKNOWN') AS premis_desc,
        COALESCE(weapon_used_cd, '0') AS weapon_used_cd,
        COALESCE(weapon_desc, 'UNKNOWN') AS weapon_desc,
        COALESCE(status, 'UNKNOWN') AS status,
        status_desc,
        COALESCE(crm_cd_1, 'UNKNOWN') AS crm_cd_1,
        COALESCE(crm_cd_2, 'UNKNOWN') AS crm_cd_2,
        COALESCE(crm_cd_3, 'UNKNOWN') AS crm_cd_3,
        COALESCE(crm_cd_4, 'UNKNOWN') AS crm_cd_4,
        location,
        COALESCE(cross_street, 'UNKNOWN') AS cross_street,
        NULLIF(lat, 0) AS lat,
        NULLIF(lon, 0) AS lon
    FROM raw.tb_crime_los_angeles
    WHERE
        1=1
        and dr_no is not null

)

SELECT *
FROM base
