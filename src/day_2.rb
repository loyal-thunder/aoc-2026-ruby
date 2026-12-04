# input file: day_2.txt
# sorry for the delay! it's day 5 already...
# TODO: explain the puzzle better later

# returns an integer: the number of steps required to go from START to END.
# (obviously it wraps back at the edge)
def advance(start_state, end_state)
  return end_state - start_state if start_state < end_state
  return (6 - start_state) + end_state if start_state >= end_state
end

HASHMAP = {"r" => 1, "o" => 2, "y" => 3, "g" => 4, "b" => 5, "v" => 6}
HASHMAP.default = 0


# main function

def solve()
  input_string = File.open("day_2.txt", "r").read()
  as_integers = input_string.chars.map { |c| HASHMAP[c] }


  # for some reason i can't get rid of a newline in day_2.txt so
  # we need this ugly pop() to get rid of it... i spent days trying
  # to figure out why the program wasn't working and in the end
  # it's just a stupid newline...
  as_integers.pop() # remove the newline
  total_distance = 0
  current_state = 1 # = RED
  as_integers.each do |n|
    total_distance += advance(current_state, n)
    current_state = n
  end

  total_distance

end

puts "the solution is #{solve()}!"
