# Digit Calculator - Ruby

base = 520541700
exponent = 131072

puts "DIGIT CALCULATOR"
puts "----------------"

# Calculate the number of digits using logarithms
digit_count = (exponent * Math.log10(base)).floor + 1

formatted_count = digit_count.to_s.reverse
                        .gsub(/(\d{3})(?=\d)/, '\1 ')
                        .reverse

puts "\nResults:"
puts "Base: #{base}"
puts "Exponent: #{exponent}"
puts "Estimated number of digits: #{formatted_count}"
