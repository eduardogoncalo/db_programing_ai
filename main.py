import logging
import runpy
import time
from pathlib import Path
import sys


PROJECT_ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(PROJECT_ROOT))

import db.db_ingestor as ingestor
from db import transform

def run_datagov_main():
    logging.info("Starting datagov main")
    runpy.run_path("datagov/main.py")
    logging.info("Finished datagov main")


def run_db_ingestor():
    logging.info("Starting db ingestor")
    ingestor.main() 
    runpy.run_path("db/db_ingestor.py")
    
    logging.info("Finished db ingestor")


def run_transform():
    logging.info("Starting transform")
    transform.main()  
    logging.info("Finished transform")




def main():
    """
    Main Orchestrator

    Purpose:
        Runs the full ETL pipeline in order: data extraction, ingestion, and transformations.

    Key Functions:
        - run_datagov_main(): fetches raw datasets from Data.gov
        - run_db_ingestor(): creates tables and loads CSVs into PostgreSQL
        - run_transform(): executes SQL transformations (trusted → refined → index)
        - main(): orchestrates the full pipeline

    Usage:
        python main.py
    """
    run_datagov_main()
    time.sleep(30)

    run_db_ingestor()
    time.sleep(30)

    run_transform()

if __name__ == "__main__":
    logging.basicConfig(level=logging.INFO)
    main()
