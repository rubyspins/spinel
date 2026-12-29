# `__exc_class(k).new(msg)` (from `k.exception(msg)` or `thread.raise(k, msg)`)
# only constructs Exception subclasses and does not widen unrelated classes'
# `#initialize` parameters.
class TaggedError < StandardError
  attr_reader :tag

  def initialize(msg = "default")
    @tag = "tagged:#{msg}"
    super(msg)
  end
end

class PlainError < StandardError; end

class Counter
  attr_reader :n

  def initialize(n)
    @n = n
  end

  def double = @n * 2
end

CLASSES = [Counter, TaggedError, PlainError]

def make_exc(klass, msg)
  klass.exception(msg)
end

def interrupt_with(klass, msg)
  ready = Queue.new
  t = Thread.new do
    ready.push(true)
    sleep 5
    :never
  rescue Exception => e
    [e.class, e.message, e.is_a?(TaggedError) ? e.tag : nil]
  end
  ready.pop
  sleep 0.02
  t.raise(klass, msg)
  t.value
end

e1 = make_exc(TaggedError, "boom")
puts "#{e1.class} #{e1.message} #{e1.tag}"
e2 = make_exc(PlainError, "plain")
puts "#{e2.class} #{e2.message}"
begin
  make_exc(Counter, "nope")
rescue NoMethodError => e
  puts "NoMethodError: #{e.name}"
end

p interrupt_with(TaggedError, "stop")
p interrupt_with(PlainError, "halt")
puts Counter.new(21).double
puts CLASSES.map(&:name).join(",")
