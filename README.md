# Instructions

#### Install dependencies
We recommend using Pipenv.

pip install pipenv
pipenv install

#### Start PostgreSQL Database


The project uses Docker Compose to run PostgreSQL. Make sure you have Docker and Docker Compose installed.
docker-compose up -d

If you prefer, you install/open in other way feels free.
Create your .env file with env.template

#### Run the Main Script

Once the database is running, execute the main Python script to:

Create schemas and tables.

Ingest CSV data into the raw tables.

Run transformations (trusted, refined, index schemas).
pipenv shell

python main.py

# MAIN
main.py
Main Orchestrator
Purpose

Coordinates the full ETL pipeline: data extraction, ingestion, and transformations in the correct order, with logging and controlled delays.

Key Components

run_datagov_main() – Runs datagov/main.py to fetch raw datasets.

run_db_ingestor() – Calls db.db_ingestor.main() to create tables and load CSVs into PostgreSQL.

run_transform() – Executes transform.main(), running SQL scripts in trusted, refined, and index schemas.

main() – Orchestrates the full flow: extraction → ingestion → transformation.
DataGov → Raw Ingestion → Trusted → Refined → Index


# Database Schemas

Purpose:
Organize and transform data in PostgreSQL using structured SQL scripts.

Schemas:

Raw: stores original ingested data. Tables created from db/schemas/raw/*.sql

Trusted: contains cleaned and validated data (db/schemas/trusted/*.sql)

Refined: stores transformed and enriched data ready for analysis (db/schemas/refined/*.sql)

Index: contains indexes and optimizations for performance (db/schemas/index/*.sql)

Notes:

All schemas are defined via SQL files and executed in order.

Enables reproducible ETL and consistent data transformations.



# SCRAPING
## Data GOV

#### apis.py – US Data.gov Dataset Downloader

##### Purpose:
Provides a reusable framework to fetch datasets from US Data.gov, handling rate limits, retries, and filename extraction.

Key Classes:

UsaDataGov (ABC)

Abstract base for API integrations.

_get_endpoint() must be implemented by subclasses.

_get_filename_from_response() extracts a filename from HTTP headers or URL.

get_data() fetches data with rate-limiting and retry logic.

DataSetApi

Concrete subclass; returns the provided URL as the endpoint.



#### ingestors.py
##### Purpose:
Provides a simple framework to download datasets from given URLs and write them to CSV files.

Key Classes:

DataIngestor

Manages a list of dataset URLs and a writer.

ingest() downloads each dataset via DataSetApi and writes it to CSV.


#### writers.py
##### Purpose:

Generic class to write local files, supporting JSON and CSV automatically.

Key Methods:

write_csv(content): saves CSV content (string or bytes)

write_json(content): saves Python dict/list as JSON


#### main.py 
##### Purpose:
Fetches datasets from public city portals (Los Angeles, New York, Chicago) and saves them locally. Handles multiple URLs, automatic writing, and rate-limiting.

Key Components:

DataIngestor: orchestrates downloading and writing datasets

DataWriter: saves downloaded data as CSV or JSON

# Datasets
"https://data.lacity.org/api/views/2nrs-mtv8/rows.csv?accessType=DOWNLOAD", #Eduardo 

"https://data.lacity.org/api/views/63jg-8b9z/rows.csv?accessType=DOWNLOAD", #Jessica

"https://data.ny.gov/api/views/ca8h-8gjq/rows.csv?accessType=DOWNLOAD", #Eva

"https://data.cityofchicago.org/api/views/gumc-mgzr/rows.csv?accessType=DOWNLOAD" #Arzu