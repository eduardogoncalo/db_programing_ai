import datetime
import json
import os
from pathlib import Path
from typing import Union, List


class UnsupportedDataTypeError(Exception):
    pass


class DataWriter:

    
    def __init__(self, filename) -> None:
        self.output_folder = Path("data/")
        self.output_folder.mkdir(parents=True, exist_ok=True)
        self.filename=filename


    def write_csv(self, content: Union[str, bytes]) -> Path:
        save_path = self.output_folder / self.filename


        with open(save_path,  "wb") as f:
            f.write(content)

