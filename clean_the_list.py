def clean_list(shopping_list):
    if not shopping_list:
        return shopping_list

    cleaned_list = [item.strip().capitalize() for item in shopping_list]

    if not any(item.lower() == 'milk' for item in cleaned_list):
        cleaned_list.append('Milk')

    numbered_list = [f"{i + 1}/ {item}" for i, item in enumerate(cleaned_list)]

    return numbered_list
