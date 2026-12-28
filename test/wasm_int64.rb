# spinel: int64 -- also run by `make emscripten-test-int64`, for wasm32-emscripten with --int64
class Tally
  attr_reader :total

  def initialize = @total = 2**40
  def add(number) = @total += number
end

BIG = 1 << 34
mask = 0
34.times { |bit| mask |= 1 << bit if bit.odd? }
puts BIG, mask, mask[33], -BIG >> 3

numbers = [BIG, 1, -BIG * 4, 7]
p numbers.sort, numbers.max, numbers.index(-BIG * 4), numbers.sum
p numbers.each_with_index.map { |number, index| number * index }

keys = { BIG => "a", BIG + 1 => "b" }
p keys[BIG + 1], keys.key?(1), keys.keys

tally = Tally.new
[1, 2].each { |number| tally.add(number * BIG) }
p tally.total
p [3, 4].map(&tally.method(:add))

block = proc { |a, b| a * BIG + b }
p block.call(2, 3)
mixed = [BIG, "x", 1.5, nil, :y]
p mixed, mixed.first + 1
p 1_798_300_000_123 / 1000, "1798300000123".to_i, format("%x", BIG)
p Integer.sqrt(BIG)
