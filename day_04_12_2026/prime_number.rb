base = 520541700
exponent = 131072

puts "Calculating..."

number = base ** exponent + 1

puts "Calculation completed!"
puts "Number of digits: #{number.to_s.lenght}"

# Primality test using mathematical factorization
if exponent % 3 == 0
    puts "Results: COMPOSITE"
    puts "Reason: The exponent is divisible by 3."
else
    puts "Result: Further testing required."
end