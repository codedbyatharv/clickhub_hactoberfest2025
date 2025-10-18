# array_finder.rb
# ----------------
# A simple Ruby script to search for an element in an array.
# Works for numbers or words — demonstrates Ruby’s expressive style.
#
# Example:
#   ruby array_finder.rb
#
# Author: <Your Name>
# Hacktoberfest 2025 Contribution
# License: MIT

puts "🔍 Ruby Array Finder - Hacktoberfest 2025 Edition 🔍"
print "Enter elements separated by spaces: "
elements = gets.strip.split

if elements.empty?
  puts "Array cannot be empty!"
  exit
end

print "Enter the item to search for: "
target = gets.strip

# Find all positions
positions = elements.each_index.select { |i| elements[i] == target }

if positions.empty?
  puts "❌ '#{target}' not found in the array."
else
  puts "✅ '#{target}' found at position(s): #{positions.inspect}"
end

# Bonus: show frequency of each unique item
puts "\n📊 Frequency table:"
freq = elements.tally
freq.each { |item, count| puts "  #{item}: #{count}" }
