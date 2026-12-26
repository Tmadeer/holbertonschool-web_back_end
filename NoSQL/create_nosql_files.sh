#!/bin/bash

# ============ 0-list_databases ============
cat << 'FILE_EOF' > 0-list_databases
// a script that lists all databases in MongoDB
db.adminCommand('listDatabases')
FILE_EOF

# ============ 1-use_or_create_database ============
cat << 'FILE_EOF' > 1-use_or_create_database
// a script that uses or creates a database named my_db
use my_db
FILE_EOF

# ============ 2-insert ============
cat << 'FILE_EOF' > 2-insert
// a script that inserts a document in the collection school
db.school.insert({ name: "Holberton school" })
FILE_EOF

# ============ 3-all ============
cat << 'FILE_EOF' > 3-all
// a script that lists all documents in the collection school
db.school.find()
FILE_EOF

# ============ 4-match ============
cat << 'FILE_EOF' > 4-match
// a script that lists all documents with name="Holberton school" in the collection school
db.school.find({ name: "Holberton school" })
FILE_EOF

# ============ 5-count ============
cat << 'FILE_EOF' > 5-count
// a script that counts the number of documents in the collection school
db.school.count()
FILE_EOF

# ============ 6-update ============
cat << 'FILE_EOF' > 6-update
// a script that adds a new attribute to a document in the collection school
db.school.update({name: "Holberton school"}, {$set:{"address": "972 Mission street"}}, {multi: true})
FILE_EOF

# ============ 7-delete ============
cat << 'FILE_EOF' > 7-delete
// a script that deletes all documents with name="Holberton school" in the collection school
db.school.deleteMany({ name: "Holberton school" })
FILE_EOF

# ============ 8-all.py ============
cat << 'FILE_EOF' > 8-all.py
#!/usr/bin/env python3
"""A python module that manipulates mongo DB"""

def list_all(mongo_collection):
    """A function that retrieves all elements of a mongoDB given collection.
    If no document in the collection returns an empty list"""
    return [doc for doc in mongo_collection.find()]
FILE_EOF

# ============ 9-insert_school.py ============
cat << 'FILE_EOF' > 9-insert_school.py
#!/usr/bin/env python3
"""A python module that manipulates mongo DB"""

def insert_school(mongo_collection, **kwargs):
    """Inserts a new document in a collection based on kwargs"""
    the_object = mongo_collection.insert_one(kwargs)
    return the_object.inserted_id
FILE_EOF

# ============ 10-update_topics.py ============
cat << 'FILE_EOF' > 10-update_topics.py
#!/usr/bin/env python3
"""A python module that manipulates mongo DB"""

def update_topics(mongo_collection, name, topics):
    """Changes all topics of a school document based on the name"""
    mongo_collection.update_many(
        { "name": name },
        { "$set": { "topics": topics } }
    )
FILE_EOF

# ============ 11-schools_by_topic.py ============
cat << 'FILE_EOF' > 11-schools_by_topic.py
#!/usr/bin/env python3
"""A python module that manipulates mongo DB"""

def schools_by_topic(mongo_collection, topic):
    """Returns the list of school having a specific topic"""
    return list(mongo_collection.find({ "topics": topic }))
FILE_EOF

# ============ 100-find ============
cat << 'FILE_EOF' > 100-find
// a script that lists all documents with name starting by Holberton in the collection school
db.school.find({name: {$regex: /^Holberton/}})
FILE_EOF

# ============ 101-students.py ============
cat << 'FILE_EOF' > 101-students.py
#!/usr/bin/env python3
"""A python module that manipulates mongo DB"""

def top_students(mongo_collection):
    """Returns all students sorted by average score"""
    pipeline = [
        {
            "$project": {
                "name": 1,
                "topics": 1,
                "averageScore": { "$avg": "$topics.score" }
            }
        },
        { "$sort": { "averageScore": -1 } }
    ]
    return list(mongo_collection.aggregate(pipeline))
FILE_EOF

# ============ 102-log_stats.py ============
cat << 'FILE_EOF' > 102-log_stats.py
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
FILE_EOF

# إعطاء صلاحيات التنفيذ للملفات
chmod +x 0-list_databases 1-use_or_create_database 2-insert 3-all 4-match 5-count 6-update 7-delete 8-all.py 9-insert_school.py 10-update_topics.py 11-schools_by_topic.py 100-find 101-students.py 102-log_stats.py

echo "✅ تم إنشاء جميع الملفات بنجاح!"
ls -la
