
import sys

# Allow conversion of very large integers to strings
sys.set_int_max_str_digits(0)

base = 520541700
exponent = 1311072

print("Calculating...")

number = base ** exponent + 1

print("Calculation completed!")
print(f"Number of digits: {len(str(number))}")

# Primality test using mathematical factorization
if exponent % 3 == 0:
    print("Result: COMPOSITE")
    print("Reason: The exponent is divisible by 3.")
else:
    print("Result: Further testing required.")