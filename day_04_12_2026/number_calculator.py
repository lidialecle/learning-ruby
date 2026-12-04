# Large Number Calculator - Python

import sys
import time
from pathlib import Path

# Allow conversion of very large integers to strings
sys.set_int_max_str_digits(0)

base = 520541700
exponents = [131072, 1311072]

results_dir = Path(__file__).resolve().parent.parent / "results"
results_dir.mkdir(exist_ok=True)

print("LARGE NUMBER CALCULATOR - PYTHON")
print("================================")

for exponent in exponents:
    print(f"\nTesting exponent: {exponent}")

    # Step 1: Calculate
    start_time = time.perf_counter()

    number = base ** exponent + 1

    calculation_time = time.perf_counter() - start_time

    # Step 2: Convert to decimal string
    conversion_start = time.perf_counter()

    decimal_number = str(number)

    conversion_time = time.perf_counter() - conversion_start

    # Step 3: Count digits
    digit_count = len(decimal_number)

    # Step 4: Save result
    filename = results_dir / f"python_{exponent}.txt"

    writing_start = time.perf_counter()

    filename.write_text(decimal_number, encoding="ascii")

    writing_time = time.perf_counter() - writing_start

    print(f"Digits: {digit_count:,}".replace(",", " "))
    print(f"Calculation: {calculation_time:.4f} seconds")
    print(f"Conversion: {conversion_time:.4f} seconds")
    print(f"Writing: {writing_time:.4f} seconds")
    print(f"File: {filename}")

print("\nAll calculations completed!")
