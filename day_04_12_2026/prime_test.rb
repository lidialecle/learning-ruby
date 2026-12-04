# Primality Test - Ruby

require "openssl"

base = 520541700
exponent = 131072

puts "PRIMALITY TEST - RUBY"
puts "====================="

# Step 1: Locate the previously calculated number
number_file = File.join(__dir__, "..", "results", "ruby_#{exponent}.txt")

unless File.exist?(number_file)
    abort "Error: Number file not found: #{number_file}"
end

puts "\nReading number from file..."

decimal_number = File.read(number_file).strip

unless decimal_number.match?(/\A\d+\z/)
    abort "Error: Invalid number format."
end

puts "Number loaded!"
puts "Digits: #{decimal_number.length.to_s.reverse.gsub(/(\d{3})(?=\d)/, '\1 ').reverse}"

# Step 2: Convert to OpenSSL BIGNUM
puts "\nConverting to OpenSSL BIGNUM..."

conversion_start = Process.clock_gettime(Process::CLOCK_MONOTONIC)

number = OpenSSL::BN.new(decimal_number, 10)

conversion_time = Process.clock_gettime(Process::CLOCK_MONOTONIC) - conversion_start

# Step 3: Test primality
puts "\nTesting primality using Miller-Rabin..."

test_start = Process.clock_gettime(Process::CLOCK_MONOTONIC)

result = number.prime?

test_time = Process.clock_gettime(Process::CLOCK_MONOTONIC) - test_start

# Step 4: Display results
puts "\nRESULTS"
puts "-------"
puts "Expression: #{base}^#{exponent} + 1"
puts "Number of digits: #{decimal_number.length}"
puts "Conversion time: #{conversion_time.round(4)} seconds"
puts "Primality test time: #{test_time.round(4)} seconds"

if result
    puts "Result: PROBABLE PRIME"
else
    puts "Result: COMPOSITE"
end
