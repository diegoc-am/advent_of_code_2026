class Solution
	TRACK = "roygbv".split("").freeze
	START_REARRANGE_ON = "r"
	REARRANGED_PRECEDENCE = TRACK[1...].reverse

	def calculate_distance(with: nil)
		calc_travel(with == :rearranged_program ? rearranged_program : program)
	end

	private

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
		return @rearranged_program if defined?(@rearranged_program)
		@rearranged_program = [START_REARRANGE_ON] * program.count(START_REARRANGE_ON)
		REARRANGED_PRECEDENCE.each { |e| @rearranged_program = @rearranged_program + ([e] * program.count(e)) }
		@rearranged_program
	end

	def program
		@program ||= File.read("inputs/2.txt").split("").freeze
	end
end

sol = Solution.new

puts sol.calculate_distance
puts sol.calculate_distance(with: :rearranged_program)