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

# The target may write to the literal, and any class goes into an empty one.
def fill_strs(a, arr, b)
  arr << a
  arr << b
  arr.join(",")
end

def fill_floats(a, arr, b)
  arr << a.length + 0.5
  arr.sum + b.length
end

def fill_ints(a, arr, b)
  arr << a.length
  arr << b.length
  arr.inspect
end

def fill_hash(a, h, b)
  h[a] = b
  h.inspect
end

puts fill_strs("s", ["t"], "u")
puts fill_floats("s", [1.5], "u")
puts fill_ints("s", [1], "u")
puts fill_hash("s", {"t" => "u"}, "v")
puts Runner.new(method(:fill_strs)).call_empty_array
puts Runner.new(method(:fill_strs)).call_from_array_returning.inspect
puts Runner.new(method(:fill_floats)).call_empty_array
puts Runner.new(method(:fill_ints)).call_empty_array
puts Runner.new(method(:fill_hash)).call_empty_hash

# Beside a Float every argument travels boxed.
class FloatRunner
  def initialize(fn) = @fn = fn
  def arr = @fn.call(3.5, [])
  def hash = @fn.call(3.5, {})
end

def float_arr(f, arr)
  arr << f.to_s
  arr.inspect
end

def float_hash(f, h)
  h["f"] = f
  h.inspect
end

puts float_arr(1.5, ["x"])
puts float_hash(1.5, {"x" => 2.5})
puts FloatRunner.new(method(:float_arr)).arr
puts FloatRunner.new(method(:float_hash)).hash
