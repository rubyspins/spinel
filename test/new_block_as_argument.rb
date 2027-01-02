# A block given to `new` that `initialize` passes on as a plain argument.
module M
  def self.keep(block) = block.nil? ? "lost" : block.call(3)
end

class C
  attr_reader :got

  def initialize(&block)
    @got = M.keep(block)
  end
end

p C.new { |x| x + 1 }.got

class D < C
end
p D.new { |x| x + 2 }.got

class E < C
  def initialize(n, &block)
    super(&block)
    @n = n
  end
end
p E.new(1) { |x| x + 3 }.got

class F
  attr_reader :got

  def initialize(a, b: 2, &block)
    @a = a
    @got = hold(block, b)
  end

  def hold(callable, n) = callable ? callable.call(n) : "lost"
end
p F.new(1) { |x| x * 10 }.got
p F.new(1, b: 5) { |x| x * 10 }.got
p F.new(1).got

class G
  attr_reader :list

  def initialize(&block)
    @list = [block]
  end
end
p G.new { |x| x }.list.first.nil?
