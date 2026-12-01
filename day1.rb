require 'set'

File.read("inputs/1.txt").split("\n").map(&:to_i)
	.each.with_object(Hash.new { |h, k| h[k] = 0 }) { |n, o| o[n] +=1 }
	.each.with_object(Hash.new { |h, k| h[k] = Set.new }) { |(k, v), o| o[v].add(k) }
	.sort {|x,y| y <=> x }.flat_map { |_, v| v.to_a }
	.tap do |v|
		puts v.first(3).inject(:*)
		puts v.last(3).inject(:*)
	end