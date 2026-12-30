# What each_with_index hands back to the receiver's each: the block's answer,
# from a program's each or an Enumerator's block, wherever the receiver is read.
class Source
  include Enumerable
  def initialize(*a) = @a = a
  def each
    @a.each { |x| puts "fed #{yield(x).inspect}" }
    self
  end
end

class Pairs
  include Enumerable
  def each
    puts "pair #{yield(1, 2).inspect}"
    puts "pair #{yield(3, 4).inspect}"
  end
end

Source.new(5, 6).each_with_index { |x, i| x * 10 + i }
Source.new("a").each_with_index { |x, i| "#{x}#{i}" }
Source.new(1, 2, 3).each_with_index { |x, i| next :odd if x.odd?; x }
Pairs.new.each_with_index { |x, i| [x, i] }

e = Enumerator.new { |y| puts "got #{y.yield(7).inspect}"; puts "got #{y.yield(8).inspect}" }
e.each_with_index { |x, i| x + i }

[Source.new(1, 2), [3, 4], { k: 1 }, (5..6)].each do |s|
  s.each_with_index { |x, i| p [x, i]; i.zero? ? nil : "last" }
end

# an Array's walk drops the answer
out = []
[4, 5].each_with_index { |x, i| out << x * i }
p out
