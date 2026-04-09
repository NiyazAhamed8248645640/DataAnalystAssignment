def remove_duplicates(s):
    result = ""
    for char in s:
        if char not in result:
            result += char
    return result

input_str = input("Enter string: ")
print(f"Result: {remove_duplicates(input_str)}")
