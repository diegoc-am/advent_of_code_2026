class Solution
	TRACK = "roygbv".split("").freeze
	REARRANGED_PRECEDENCE = ["r"] + TRACK[1...].reverse

	def initialize(input)
		@program = input.freeze
	end

	def calculate_distance(with: nil)
		calc_travel(with == :rearranged_program ? rearranged_program : program)
	end

	private

	attr_reader :program

	def calc_travel(program)
		previous_position = 0
		travel = 0
		current = 0
		program.each do |w|
			current = current + 1 until w == TRACK[current % TRACK.size] and previous_position != current

			travel = travel + current - previous_position
			previous_position = current
		end	
		travel
	end

	def rearranged_program
		@rearranged_program ||= REARRANGED_PRECEDENCE.flat_map { |e| [e] * appearances[e] }
	end

	def appearances
		@appearances ||= program.each.with_object(Hash.new(0)) { |e, h| h[e] += 1 }
	end
end

sol = Solution.new(File.read("inputs/2.txt").split(""))

star_one = sol.calculate_distance
star_two = sol.calculate_distance(with: :rearranged_program)

raise unless star_one == 3600
raise unless star_two == 5911

puts "*: #{star_one}"
puts "**: #{star_two}"