import json

class User:
    username = 'user'
    email = 'something@mail.com'

def create_new_user(registration_str):
    try:
        data = json.loads(registration_str)
        if "username" in data and "email" in data:
            user = User()
            user.username = data["username"]
            user.email = data["email"]
            return user
    except json.JSONDecodeError:
        pass
    return User()

def user_to_json(user):
    user_dict = {k: v for k, v in user.__dict__.items()}
    return json.dumps(user_dict)
