class Runner
  def initialize(fn)
    @fn = fn
  end

  def call_empty_array
    @fn.call("a", [], "b")
  end

  def call_empty_hash
    @fn.call("a", {}, "b")
  end

  def call_from_array_returning
    res = @fn.call("x", [], "y")
    [res]
  end
end

def join_arr(a, arr, b)
  "#{a}:#{arr.length}:#{arr.join(",")}:#{b}"
end

def join_hash(a, h, b)
  "#{a}:#{h.length}:#{b}"
end

puts join_arr("seed", ["one", "two"], "end")
r1 = Runner.new(method(:join_arr))
puts r1.call_empty_array
puts r1.call_from_array_returning.inspect

puts join_hash("seed", {"k" => "v"}, "end")
r2 = Runner.new(method(:join_hash))
puts r2.call_empty_hash
