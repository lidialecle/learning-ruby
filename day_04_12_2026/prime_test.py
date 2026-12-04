# Primality Test - Python

import time
from sympy import isprime

base = 520541700
exponent = 131072

print("PRIMALITY TEST - PYTHON")
print("=======================")

print(f"\nExpression: {base}^{exponent} + 1")

# Step 1: Calculate the number
print("\nCalculating number...")

start_time = time.perf_counter()

number = base ** exponent + 1

calculation_time = time.perf_counter() - start_time

print(f"Calculation completed in {calculation_time:.4f} seconds")

# Step 2: Test primality
print("\nTesting primality...")

test_start = time.perf_counter()

result = isprime(number)

test_time = time.perf_counter() - test_start

# Step 3: Display results
print("\nRESULTS")
print("-------")
print(f"Is prime: {result}")
print(f"Primality test time: {test_time:.4f} seconds")

if result:
    print("Conclusion: PROBABLE PRIME (BPSW test)")
else:
    print("Conclusion: COMPOSITE")
