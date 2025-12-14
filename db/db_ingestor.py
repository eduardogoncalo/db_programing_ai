import pandas as pd
from psycopg2.extras import execute_values
from db.config import conn
from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parent.parent 

def run_sql_file(sql_path: str):
    with conn, conn.cursor() as cur:
        with open(sql_path, "r") as f:
            cur.execute(f.read())

def parse_numeric(value, dtype):

    if pd.isna(value):
        return None
    if dtype.kind in ("i", "u"):  # inteiro ou unsigned
        return int(value)
    elif dtype.kind == "f":       # float
        return float(value)
    return value

def load_csv_to_db(csv_path: str, table_name: str, batch_size: int = 1000):
    df_iter = pd.read_csv(csv_path, chunksize=batch_size)

    for df in df_iter:
        numeric_cols = df.select_dtypes(include=["int64", "float64"]).columns.tolist()

        records = []
        for _, row in df.iterrows():
            record = tuple(
                parse_numeric(row[col], df[col].dtype) if col in numeric_cols else row[col]
                for col in df.columns
            )
            records.append(record)

        insert_sql = f"""
            INSERT INTO {table_name} VALUES %s
            ON CONFLICT DO NOTHING;
        """

        with conn, conn.cursor() as cur:
            execute_values(cur, insert_sql, records)

def extract_table_name(sql_path: str) -> str:
    file_stem = Path(sql_path).stem  
    if "_" not in file_stem:
        raise ValueError(f"SQL file name '{file_stem}' does not follow the pattern '<layer>_<table_name>'")
    
    schema, table = file_stem.split("_", 1)
    return f"{schema}.{table}"

def main():
    files = [ {"csv": "data/Crime_Data_from_2010_to_2019.csv", "sql": "db/schemas/raw/raw_tb_crime_los_angeles.sql"}, 
             {"csv": "data/Crime_Data_from_2020_to_Present.csv", "sql": "db/schemas/raw/raw_tb_crime_los_angeles.sql"}, 
             {"csv": "data/Index_Crimes_by_County_and_Agency__Beginning_1990.csv", "sql": "db/schemas/raw/raw_tb_crime_us_counties.sql"}, 
             {"csv": "data/Violence_Reduction_-_Victims_of_Homicides_and_Non-Fatal_Shootings.csv", "sql": "db/schemas/raw/raw_tb_violence_victims.sql"} 
             ]

    for file in files:
        csv_path = Path(file["csv"])
        if not csv_path.exists():
            print(f"File was not found: {csv_path}")

    run_sql_file("db/schemas/schemas.sql") 
    for file in files:
        table_name = extract_table_name(file["sql"])
        print(f"Create Table: {table_name}")
        run_sql_file(file["sql"])
        print(f"Inserting Data: {file['csv']} -> {table_name}")
        load_csv_to_db(file["csv"], table_name)
    print("End")


if __name__ == "__main__":
    main()