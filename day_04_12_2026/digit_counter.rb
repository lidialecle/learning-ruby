# Digit Counter - Ruby

puts "DIGIT COUNTER"
puts "------------"

print "Enter a number: "
number = gets.chomp.strip

# Validate input
if number.match?(/\A-?\d+\z/)
    digits = number.delete("-")
    digit_count = digits.length

    formatted_count = digit_count.to_s.reverse
                                .gsub(/(\d{3})(?=\d)/, '\1 ')
                                .reverse

    puts "\nResults:"
    puts "Number: #{number}"
    puts "Number of digits: #{formatted_count}"
else
    puts "\nInvalid input. Please enter an integer."
end
