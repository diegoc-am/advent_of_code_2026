class Solution
	TREE = "\#"

	def initialize(input_path)
		@input = File.read(input_path).split("\n").map { |e| e.split("") }.freeze
	end

	def squares
		return @squares if defined?(@squares)
		@squares = []
		@input.each.with_index { |row, i| row.each.with_index { |node, j| @squares.push(*find_squares(i, j)) if node == TREE } }
		@squares = @squares.uniq
	end

	def count
		squares.size
	end

	private

	def find_squares(x, y)
		origin = Point.new(x: x, y: y)

		@input.each_with_index.flat_map do |row, i|
			row.each_with_index.filter_map do |node, j|
			  next unless node == TREE
			  next if i == x && j == y

			  square = Square.new(
			    origin,
			    Point.new(x: i, y: j),
			    @input,
			    TREE
			  )

			  square if square.valid?
			end
		end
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

	alias == eql?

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
		dx = top_right.x - top_left.x
		dy = top_right.y - top_left.y

		return false if dx.zero? && dy.zero?

		rotation = Point.new(x: -dy, y: dx)

		@bottom_right = Point.new(
		  x: top_right.x + rotation.x,
		  y: top_right.y + rotation.y
		)

		@bottom_left = Point.new(
		  x: top_left.x + rotation.x,
		  y: top_left.y + rotation.y
		)

		[
		  top_left,
		  top_right,
		  bottom_right,
		  bottom_left
		].all? { |point| tree?(point) }
	end

	def to_s
		[top_left, top_right, bottom_right, bottom_left].map(&:to_s).join
	end

	def id
		[
			top_left,
			top_right,
			bottom_right,
			bottom_left
		].map { |p| [p.x, p.y] }.sort
	end

	def eql?(other)
		id == other.id
	end

	def hash
		id.hash
	end

	private

	def tree?(point)
		return false if point.x.negative? || point.y.negative?
		return false if point.x >= grid.size
		return false if point.y >= grid[point.x].size

		grid[point.x][point.y] == tree_marker
	end

	attr_reader :grid, :tree_marker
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
	{ path: "inputs/3_one.txt", count: 5 },
	{ path: "inputs/3_two_squares.txt", count: 3 },
	{ path: "inputs/3_five_squares.txt", count: 6 },
	{ path: "inputs/3_thirty.txt", count: 50 },
	# { path: "inputs/3.txt", count: 267 } # *
	{ path: "inputs/3.txt", count: 893 } # **,
].each do |h|
	sol = Solution.new(h[:path])
	raise "#{sol} count expected #{h[:count]}, got #{sol.count}" unless sol.count == h[:count]
end

puts "*: #{Solution.new("inputs/3.txt").count}"