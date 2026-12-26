#!/usr/bin/env python3
"""A python module that provides stats about Nginx logs"""

from pymongo import MongoClient

def log_stats():
    """Provides some stats about Nginx logs stored in MongoDB"""
    client = MongoClient('mongodb://127.0.0.1:27017')
    collection = client.logs.nginx

    total = collection.count_documents({})
    print(f"{total} logs")

    print("Methods:")
    for method in ["GET", "POST", "PUT", "PATCH", "DELETE"]:
        count = collection.count_documents({ "method": method })
        print(f"\tmethod {method}: {count}")

    status_check = collection.count_documents({ "method": "GET", "path": "/status" })
    print(f"{status_check} status check")

    print("IPs:")
    pipeline = [
        { "$group": { "_id": "$ip", "count": { "$sum": 1 } } },
        { "$sort": { "count": -1 } },
        { "$limit": 10 }
    ]
    for ip in collection.aggregate(pipeline):
        print(f"\t{ip['_id']}: {ip['count']}")

if __name__ == "__main__":
    log_stats()
