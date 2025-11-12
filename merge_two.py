import json

def merge_two(first_dict):
    merged_dict = first_dict.copy()

    while True:
        print("Add a new entry:")
        key = input("key: ")
        if key.lower() == "exit":
            break
        value = input("value: ")

        merged_dict[key] = int(value)

    return json.dumps(merged_dict)
