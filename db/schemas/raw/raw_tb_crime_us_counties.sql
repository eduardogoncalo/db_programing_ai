CREATE TABLE IF NOT EXISTS raw.tb_crime_us_counties (
    county TEXT,
    agency TEXT,
    year INTEGER,
    months_reported FLOAT,
    index_total INTEGER,
    violent_total INTEGER,
    murder INTEGER,
    rape INTEGER,
    robbery INTEGER,
    aggravated_assault INTEGER,
    property_total INTEGER,
    burglary INTEGER,
    larceny INTEGER,
    motor_vehicle_theft INTEGER,
    region TEXT
);
