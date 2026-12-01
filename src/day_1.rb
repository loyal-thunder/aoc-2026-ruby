# The elves tasked me to find, given a list of integers,
# the three single integers with the most occurrences.
# sounds easy enough.
# the file is: day_1.txt (file included in this repository)
# after finding the three numbers, the final answer is obtained
# by multiplying the three numbers together.


# main function to solve the problem.
def solve()
  input = File.open("day_1.txt", "r")
  as_string = File.read(input)

  #hashmap of numbers to count every occurrence
  number_map = Hash.new(0) # 0 is the default value, we need integers

  # a clever block to go line by line and
  # increase each found number's occurrence count by 1 at the same time.
  as_string.lines.each { |line| number_map[line.to_i()] += 1 }

  number_map.sort_by{|number, count| count}
            .to_h # i hate that sorting a hash turns into an array... why...
            .keys # we just need the keys! (that is, the actual numbers)
            .reverse # needed! ruby sorts in ASCENDING order by default!
            .first(3) # the first three numbers!
            .inject(:*) # multiplies the three numbers!
end

puts "the solution is #{solve()}!"
