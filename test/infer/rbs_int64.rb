# --rbs-int64: an Integer in a signature is a machine word. A boxed value that
# reaches one is checked there, whatever the way in, and the slot stays typed.
module Half
  extend self
  #: (Integer) -> Integer
  def of(n) = n / 2
  #: (Integer) -> Integer
  def twice(n)
    n * 2
  end
  def through(value) = of(value)
end

class Tile
  #: (Integer) -> void
  def initialize(number) = @number = number
  #: (Integer) -> Integer
  def self.suit(n) = n / 9
  #: (Integer) -> Integer
  def plus(other) = @number + other
  #: (untyped) -> Integer
  def pick(list) = list[0]
end

class Room
  def plus(other) = "room #{other}"
end

#: (Integer) -> Integer
def low(n) = n & 7

def told
  yield.to_s
rescue NoMethodError, TypeError, RangeError => e
  e.class.name
end

tile = Tile.new(4)
either = [tile, Room.new][0]
[10, "x", :a, 2.5, 2**70].each do |v|
  puts [told { Half.of(v) }, told { Half.twice(v) }, told { Half.through(v) }, told { Tile.suit(v) }, told { tile.plus(v) },
        told { either.plus(v) }, told { tile.pick([v]) }, told { low(v) }, told { Tile.new(v).plus(1) }].join(" ")
end
box = [10, "x", nil]
puts told { Half.of(box[0]) }, told { Half.of(box[1]) }, told { Tile.suit(box[1]) }
