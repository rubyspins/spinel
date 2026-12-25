# A boxed receiver that may be a builtin's Class: a call with a count that class method refuses is CRuby's
# ArgumentError there, and does not refuse the program or stop the compiler.
def pick(options, id)
  options.find { |o| o["id"] == id }
end

def make(k, &blk)
  k.new(&blk)
end

class Holder
  def initialize
    yield 1 if block_given?
  end
end

def try
  p yield
rescue ArgumentError => e
  puts e.message
end

values = [[{ "id" => 1 }], Encoding]
try { pick(values[ARGV.size], 1) }
try { pick(values[ARGV.size + 1], 1) }

makers = [Holder, File]
try { make(makers[ARGV.size]) { |x| p x }.class }
try { make(makers[ARGV.size + 1]) { |x| p x }.class }

blk = proc { |x| x }
try { File.new(&blk) }
