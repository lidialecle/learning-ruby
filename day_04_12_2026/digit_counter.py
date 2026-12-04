# Digit Counter - Python

print("DIGIT COUNTER")
print("------------")

number = input("Enter a number: ").strip()

# Validate input
if number.lstrip("-").isdigit() and number != "-":
    digits = number.lstrip("-")
    digit_count = len(digits)

    formatted_count = f"{digit_count:,}".replace(",", " ")

    print("\nResults:")
    print(f"Number: {number}")
    print(f"Number of digits: {formatted_count}")
else:
    print("\nInvalid input. Please enter an integer.")
