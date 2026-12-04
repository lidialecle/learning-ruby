# Digit Calculator - Python

import math

base = 520541700
exponent = 131072

print("DIGIT CALCULATOR")
print("----------------")

# Calculate the number of digits using logarithms
digit_count = math.floor(exponent * math.log10(base)) + 1

formatted_count = f"{digit_count:,}".replace(",", " ")

print("\nResults:")
print(f"Base: {base}")
print(f"Exponent: {exponent}")
print(f"Estimated number of digits: {formatted_count}")
