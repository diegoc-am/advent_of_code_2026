class Solution
	TREE = "\#"

	def initialize(input_path)
		@input = File.read(input_path).split("\n").map { |e| e.split("") }.freeze
	end

	def squares
		return @squares if defined?(@squares)
		@squares = []
		@input.each.with_index { |row, i| row.each.with_index { |node, j| @squares.push(*find_squares(i, j)) if node == TREE } }
		@squares
	end

	def count
		squares.size
	end

	private

	def find_squares(x, y)
		result = Range.new(x, @input[x].size, true)
			.map { |i| Point.new(x: i, y: y) if @input[i][y] == TREE && i != x }
			.compact
			.map do |node, a| 
				square = Square.new(Point.new(x: x, y: y), node, @input, TREE)
				square if square.valid?
			end
		
		result.compact
	end
	
	def to_s
		"\n#{@input.map { |e| e.join("") }.join("\n")}"
	end

	private

	def find_square(top_left, top_right)
		
	end
end

class Square

	attr_reader :top_left, :top_right, :bottom_right, :bottom_left

	def initialize(top_left, top_right, grid, tree_marker)
		@top_left = top_left
		@top_right = top_right
		@bottom_right = nil
		@bottom_left = nil
		@grid = grid
		@tree_marker = tree_marker
	end

	def distance
		@distance ||= top_right.x - top_left.x
	end

	def valid?
		@bottom_right = traverse_down
		@bottom_left = traverse_left

		[@top_left, @top_right, @bottom_right, @bottom_left].all?
	end

	def to_s
		[top_left, top_right, bottom_right, bottom_left].map(&:to_s).join
	end

	private

	attr_reader :grid, :tree_marker

	def traverse_down(from: :top_right)
		from = self.public_send(from) if from.is_a?(Symbol)
		return unless from
		return if grid[from.x][from.y].nil?
		down_node = grid[from.x][from.y + distance]
		return if down_node.nil?
		return Point.new(x: from.x, y: from.y + distance) if down_node == tree_marker
	end

	def traverse_left(from: :bottom_right)
		from = self.public_send(from) if from.is_a?(Symbol)
		return unless from
		return if grid[from.x][from.y].nil?
		left_node = grid[from.x - distance][from.y]
		return if left_node.nil?
		return Point.new(x: from.x - distance, y: from.y) if left_node == tree_marker
	end
end

class Point
	attr_reader :x, :y
	def initialize(x:, y:)
		@x = x
		@y = y
	end

	def to_s
		"(#{x}, #{y})"
	end
end

[
	{ path: "inputs/3_basic.txt", count: 1 },
	{ path: "inputs/3_one.txt", count: 1 },
	{ path: "inputs/3_two_squares.txt", count: 2 },
	{ path: "inputs/3_five_squares.txt", count: 5 },
	{ path: "inputs/3_thirty.txt", count: 30 },
	{ path: "inputs/3.txt", count: 267 } # *
].each do |h|
	sol = Solution.new(h[:path])
	raise "#{sol} count expected #{h[:count]}, got #{sol.count}" unless sol.count == h[:count]
end

puts "*: #{Solution.new("inputs/3.txt").count}"