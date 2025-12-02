# 02_Remove_Duplicates.py

def remove_duplicates(input_string):
    result = ""
    for char in input_string:
        if char not in result:
            result += char
    return result

if __name__ == "__main__":
    test_strings = ["banana", "mississippi", "hello world", "data analysis"]
    for s in test_strings:
        print(f"Original: {s} → Without duplicates: {remove_duplicates(s)}")
