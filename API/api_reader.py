import json

# Read API data from JSON file
with open("users.json", "r") as file:
    users = json.load(file)

print("===== API USER INFORMATION =====")

# Display user details
for user in users:
    print("\nUser ID:", user["id"])
    print("Name:", user["name"])
    print("Email:", user["email"])
    print("City:", user["address"]["city"])

print("\nTotal users:", len(users))
