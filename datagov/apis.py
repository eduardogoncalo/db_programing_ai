import datetime
from abc import ABC, abstractmethod

import logging
import ratelimit
import requests
from urllib.parse import unquote
import cgi
from backoff import on_exception, expo

logger = logging.getLogger(__name__)
logging.basicConfig(level=logging.INFO)


class UsaDataGov(ABC):
    def __init__(self, url: str) -> None:
        self.url = url
        #self.base_endpoint = "https://catalog.data.gov/dataset?res_format=XML"

    @abstractmethod
    def _get_endpoint(self, **kwargs) -> str:
        pass


    @staticmethod
    def _get_filename_from_response(url: str, response: requests.Response) -> str:
        cd = response.headers.get("Content-Disposition")
        if cd:
            value, params = cgi.parse_header(cd)
            filename = params.get("filename") or params.get("filename*")
            if filename:
                return unquote(filename)

        last = unquote(url.split("/")[-1].split("?")[0])
        if last:
            return last

        return "download.csv"

    @on_exception(expo, ratelimit.exception.RateLimitException, max_tries=3)
    @ratelimit.limits(calls=30, period=30)
    @on_exception(expo, requests.exceptions.HTTPError, max_tries=10)
    def get_data(self, **kwargs) -> dict:
        endpoint = self._get_endpoint(**kwargs)
        logger.info(f"Getting data from endpoint: {endpoint}")
        response = requests.get(endpoint)
        response.raise_for_status()
        filename = self._get_filename_from_response(endpoint, response)
        return response.content, filename


class DataSetApi(UsaDataGov):
    def _get_endpoint(self) -> str:
        return f"{self.url}"


url = "https://data.lacity.org/api/views/2nrs-mtv8/rows.csv?accessType=DOWNLOAD"

x, y= DataSetApi(url=url).get_data()
print(y)