import logging
from pathlib import Path
from db.db_ingestor import run_sql_file


logger = logging.getLogger(__name__)
logging.basicConfig(level=logging.INFO)

def run_sql_folder(sql_folder: Path):
    for file_path in sorted(sql_folder.glob("*.sql")):  
        try:
            run_sql_file(file_path)
            logger.info(f"Finished {file_path.name}")
        except Exception as e:
            logger.error(f"Error running {file_path.name}: {e}")

def main():
    base_path = Path("project_programing_ai/db/schemas")
    
    
    logger.info("Starting TRSFORM - Trusted")
    run_sql_folder(base_path / "trusted")

    logger.info("Starting TRANSFORM - Refined")
    run_sql_folder(base_path / "refined")

    logger.info("Starting TRANSFORM - Index")
    run_sql_folder(base_path / "index")

    logger.info("All transformations finished")


if __name__ == "__main__":
    main()
