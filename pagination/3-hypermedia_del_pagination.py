#!/usr/bin/env python3
"""
Deletion-resilient hypermedia pagination
"""
import csv
from typing import Dict, List


class Server:
    """Server class to paginate a database of popular baby names.
    """
    DATA_FILE = "Popular_Baby_Names.csv"

    def __init__(self) -> None:
        """Initialize the server with empty dataset caches.
        """
        self.__dataset = None
        self.__indexed_dataset = None

    def dataset(self) -> List[List]:
        """Cached dataset
        """
        if self.__dataset is None:
            with open(self.DATA_FILE) as f:
                reader = csv.reader(f)
                dataset = [row for row in reader]
            self.__dataset = dataset[1:]

        return self.__dataset

    def indexed_dataset(self) -> Dict[int, List]:
        """Dataset indexed by sorting position, starting at 0
        """
        if self.__indexed_dataset is None:
            dataset = self.dataset()
            self.__indexed_dataset = {
                i: dataset[i] for i in range(len(dataset))
            }
        return self.__indexed_dataset

    def get_hyper_index(self, index: int = None,
                        page_size: int = 10) -> Dict:
        """Return a page starting at the given index, skipping any
        rows that were deleted from the dataset.
        """
        indexed = self.indexed_dataset()
        last = max(indexed)
        assert isinstance(index, int) and 0 <= index <= last
        assert isinstance(page_size, int) and page_size > 0

        data = []
        next_index = None
        for current in range(index, last + 1):
            if current not in indexed:
                continue
            if len(data) == page_size:
                next_index = current
                break
            data.append(indexed[current])

        return {
            'index': index,
            'data': data,
            'page_size': len(data),
            'next_index': next_index
        }
