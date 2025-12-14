import datetime
import time

from datagov.ingestors import DataIngestor
from datagov.writers import DataWriter

if __name__ == "__main__":
    data_ingestor = DataIngestor(
        writer=DataWriter,
        urls=["https://data.lacity.org/api/views/2nrs-mtv8/rows.csv?accessType=DOWNLOAD", #Eduardo 
              "https://data.lacity.org/api/views/63jg-8b9z/rows.csv?accessType=DOWNLOAD", #Jessica
              "https://data.ny.gov/api/views/ca8h-8gjq/rows.csv?accessType=DOWNLOAD", #Eva
              "https://data.cityofchicago.org/api/views/gumc-mgzr/rows.csv?accessType=DOWNLOAD"] #Arzu
    )

    data_ingestor.ingest()

