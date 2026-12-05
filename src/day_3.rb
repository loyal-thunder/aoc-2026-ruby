# day 3.
# This is a recursive problem if i ever saw one...

# first off, let's load the file as usual:
INPUT_FILE = File.open("day_3.txt", "r").read()

# i feel like doing a fancy one. Let's make a Matrix-ish class!
class Forest
  @rows = []
  @columns = []
  @side_length = 0
  @max_index = 0
  # input is a string in this exercise, no need to generalize...
  def initialize(input)

    # assumption: every line is the same length (true in this case)
    @rows = input.lines.map(&:chomp).map(&:chars) # this also removes newlines!
    @side_length = @rows[0].size()
    @max_index =  @side_length - 1
    @columns = (0..@max_index).map { |i| @rows.map { |r| r[i] } }
  end

  # find all the sub-matrices of the current matrix.
  # a sub-matrix is any *square* matrix contained in this one.
  def children()
    (0..@max_index).to_a.product((0..@max_index).to_a).map do |x, y|
      mx = @max_index - x # distance from x to the right edge
      my = @max_index - y # distance from y to the bottom edge

      sq = [mx, my].min # The longest distance that is valid for both x AND y

      # we start from 1 because a distance of zero is meaningless
      (1..sq).map { |d| [[x, y], [x+d, y], [x+d, y+d], [x, y+d]] }
    end.flatten(1)
  end

  def subsquares() = children().filter { |c| square? c }

  # the main function for part 1
  def solve_part_1() = subsquares().size

  # function to find the maximum rotation possible for a square
  def leeway(((x1, y1), (x2, y2), (x3, y3), (x4, y4))) = x2 - x1 - 1

  def rotate_all(squares) = \
    squares
      .map { |sq| (0..leeway(sq)).map { |n| rotate(sq, n) } }
      .flatten(1)
      .filter { |sq| square? sq }

  def solve_part_2()
    # we use the children method to get all possible squares
    # including the ones that aren't squares. then we rotate each
    # one of them multiple times, collecting the resulting potential squares.
    # finally, we check how many of them are actually, really squares.
    # that is the final result.

    squares = children()

    rotate_all(squares).size()
  end

  # destructuring in the argument list
  def rotate(((x1, y1), (x2, y2), (x3, y3), (x4, y4)), n) = \
    [[x1 + n, y1], [x2, y2 + n], [x3 - n, y3], [x4, y4 - n]]

  # arr is an array of 4 pairs of points that represent edges of a (sub)matrix.
  # it simply checks if the edges are trees ("#").
  def square?(arr) = arr.filter { |x, y| @rows[x][y] == "#" } == arr
end

f = Forest.new(INPUT_FILE)

puts "The solution to part 1 is #{f.solve_part_1}"

puts "The solution to part 2 is #{f.solve_part_2}"
