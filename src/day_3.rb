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
      (1..sq).map { |d| [[x, y], [x+d, y], [x, y+d], [x+d, y+d]] }

    end.flatten(1)
  end

  # the main function (lol)
  def solve() = children().filter { |c| square? c }.size

  # arr is an array of 4 pairs of points that represent edges of a (sub)matrix.
  # it simply checks if the edges are trees ("#").
  def square?(arr) = arr.filter { |x, y| @rows[x][y] == "#" } == arr
end

f = Forest.new(INPUT_FILE)

puts "The solution is #{f.solve}"
