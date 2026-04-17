from flask import Flask
from pymongo import MongoClient, ReturnDocument
import os

app = Flask(__name__)

def get_db():
    mongo_uri = os.getenv("MONGO_URI")
    if not mongo_uri:
        return None
    client = MongoClient(mongo_uri, serverSelectionTimeoutMS=2000)
    return client["terraform_lab"]

@app.route("/")
def index():
    db = get_db()
    if db is None:
        return "Flask is running. MongoDB will be attached in a later step."
    try:
        stats = db["stats"]
        doc = stats.find_one_and_update(
            {"_id": "hits"},
            {"$inc": {"count": 1}},
            upsert=True,
            return_document=ReturnDocument.AFTER,
        )
        return f"USF Terraform lab is live. Page hits stored in MongoDB: {doc['count']}"
    except Exception as exc:
        return f"Flask is running, but MongoDB is not ready yet: {exc}"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)