#!/usr/bin/env python3
"""A python module that manipulates mongo DB"""

def update_topics(mongo_collection, name, topics):
    """Changes all topics of a school document based on the name"""
    mongo_collection.update_many(
        { "name": name },
        { "$set": { "topics": topics } }
    )
