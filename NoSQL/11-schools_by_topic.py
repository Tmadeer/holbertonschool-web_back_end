#!/usr/bin/env python3
"""A python module that manipulates mongo DB"""

def schools_by_topic(mongo_collection, topic):
    """Returns the list of school having a specific topic"""
    return list(mongo_collection.find({ "topics": topic }))
