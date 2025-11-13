import json
import os

def credentials_search():
    file_name = "logs.json"
    credentials_file = "credentials.json"

    if not os.path.isfile(file_name):
        return

    try:
        with open(file_name, "r") as file:
            data = json.load(file)
    except (json.JSONDecodeError, FileNotFoundError):
        return

    found = {}

    def search_keys(obj):
        if isinstance(obj, dict):
            for key, value in obj.items():
                if key in ("password", "secret"):
                    found[key] = value
                else:
                    search_keys(value)
        elif isinstance(obj, list):
            for item in obj:
                search_keys(item)

    search_keys(data)

    if found:
        with open(credentials_file, "w") as file:
            json.dump(found, file, indent=2)
