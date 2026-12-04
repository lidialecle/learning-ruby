# Large Number Calculator - Ruby

require "fileutils"

base = 520541700
exponents = [131072, 1311072]

results_dir = File.join(__dir__, "..", "results")
FileUtils.mkdir_p(results_dir)

puts "LARGE NUMBER CALCULATOR - RUBY"
puts "================================"

exponents.each do |exponent|
    puts "\nTesting exponent: #{exponent}"

    # Step 1: Calculate
    start_time = Process.clock_gettime(Process::CLOCK_MONOTONIC)

    number = base ** exponent + 1

    calculation_time = Process.clock_gettime(Process::CLOCK_MONOTONIC) - start_time

    # Step 2: Convert to decimal string
    conversion_start = Process.clock_gettime(Process::CLOCK_MONOTONIC)

    decimal_number = number.to_s

    conversion_time = Process.clock_gettime(Process::CLOCK_MONOTONIC) - conversion_start

    # Step 3: Count digits
    digit_count = decimal_number.length

    # Step 4: Save result
    filename = File.join(results_dir, "ruby_#{exponent}.txt")

    writing_start = Process.clock_gettime(Process::CLOCK_MONOTONIC)

    File.write(filename, decimal_number)

    writing_time = Process.clock_gettime(Process::CLOCK_MONOTONIC) - writing_start

    puts "Digits: #{digit_count.to_s.reverse.gsub(/(\d{3})(?=\d)/, '\1 ').reverse}"
    puts "Calculation: #{calculation_time.round(4)} seconds"
    puts "Conversion: #{conversion_time.round(4)} seconds"
    puts "Writing: #{writing_time.round(4)} seconds"
    puts "File: #{filename}"
end

puts "\nAll calculations completed!"
