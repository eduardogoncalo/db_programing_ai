import datetime
from abc import ABC, abstractmethod
from typing import List
from datagov.apis import DataSetApi


class DataIngestor():
    def __init__(
        self, writer, urls: List[str]
    ) -> None:
        self.urls = urls
        self.writer = writer


    def ingest(self) -> None:
        for url in self.urls:
            api = DataSetApi(url=url)
            data, filename = api.get_data()
            self.writer(filename=filename).write_csv(data)



