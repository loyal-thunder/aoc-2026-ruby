# input file: day_2.txt
# sorry for the delay! it's day 5 already...
# TODO: explain the puzzle better later

# returns an integer: the number of steps required to go from START to END.
# (obviously it wraps back at the edge)
def advance(start_state, end_state)
  return end_state - start_state if start_state < end_state
  return (6 - start_state) + end_state if start_state >= end_state
end

# macros needed for part 1 and 2 of the puzzle

# needed to populate AS_INTEGERS (see below)
HASHMAP = {"r" => 1, "o" => 2, "y" => 3, "g" => 4, "b" => 5, "v" => 6}
HASHMAP.default = 0

# preliminary loading of the required file needed for part 1 and 2
INPUT_STRING = File.open("day_2.txt", "r").read()
# needed for part 1 and part 2
AS_INTEGERS = INPUT_STRING.chars.map { |c| HASHMAP[c] }

# needed for part 2. This is every move type (key part) to
# the number of times it occurs in the program (value part)
COUNTED = {1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0}
COUNTED.default = 0 # always needed so Ruby doesn't complain...

# we populate it now:
AS_INTEGERS.each { |n| COUNTED[n] += 1 }

# for some reason i can't get rid of a newline in day_2.txt so
# we need this ugly pop() to get rid of it... i spent days trying
# to figure out why the program wasn't working and in the end
# it's just a stupid newline...
AS_INTEGERS.pop() # remove the newline

# auxillary function to calculate a distance given an array of integers.

def distance(array)

  dist = 0 # return value
  current_state = 1 # RED
  array.each do |n|
    dist += advance(current_state, n)
    current_state = n
  end

  dist
end

# main function for part 1. extremely simple. basically not needed but whatever.

def solve_part_1() = distance(AS_INTEGERS)



def solve_part_2()
  # now we need to rearrange the instructions in AS_INTEGERS
  # to make the most optimal program possible, where
  # optimal = it travels the furthest.
  # note: we have an easy way to check for that...
  # we should always try to insert a symbol equal to the one we are
  # already in. for example if we are on an r, we need an r;
  # if we're on a g, we need a g, etc...
  # IF that's not available, the next best thing is the symbol right before us.
  # for example, for g, the next best thing would be y, and
  # for v, the next best thing would be b...
  # this is true for all symbols.
  # if we don't have such a symbol, we should check
  # the symbol before that, and so on...

  # that said, all that is left to do is order the
  # "instruction blocks" (all the 1's, all the 2's etc) optimally.
  # the question now becomes: how can we order the numbers
  # 1, 2, 3, 4, 5, 6 so that very number is as distant as possible from
  # the previous AND next one?
  # 1 6 5 4 3 2 is the right answer, because after every group of numbers,
  # the next one is the farthest from the one we just finished.
  # for example, 5 is the farthest away from 6,
  # 2 is the farthest away from 3 and so on...

  # this is why i love ruby, by the way:
  optimal = ([1] * COUNTED[1]) + ([6] * COUNTED[6]) + ([5] * COUNTED[5]) +
            ([4] * COUNTED[4]) + ([3] * COUNTED[3]) + ([2] * COUNTED[2])

  distance(optimal) # done!
end

puts "the solution to part 1 is #{solve_part_1()}!"

puts "the solution to part 2 is #{solve_part_2()}!"
