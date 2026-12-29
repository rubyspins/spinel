# `new` on the class a method answers gives its arguments to the classes the
# method can answer, and not to every class whose initialize takes as many.
class Reply
  attr_reader :code, :text

  def initialize(code, text)
    @code = code
    @text = text
  end

  def self.for(code)
    case code
    when "200" then return Fine
    when "404" then return Missing
    end
    code.start_with?("5") ? Broken : Reply
  end

  def self.build(code, text)
    self.for(code).new(code, text)
  end
end

class Fine < Reply; end
class Missing < Reply; end

class Broken < Reply
  def initialize(code, text)
    super(code, "broken: #{text}")
  end
end

# A subclass answers a class of its own.
class Local < Reply
  def self.for(code) = code == "1" ? Note : super
end

class Note < Local
  def initialize(code, text)
    super(code, text.upcase)
  end
end

# Handed on as a value too, so only the call can tell it is not built there.
class Point
  attr_reader :x, :y

  def initialize(x, y)
    @x = x
    @y = y
  end

  def sum = @x + @y
end

kinds = { "point" => Point }

%w[200 404 500 1].each do |code|
  replies = [Reply.for(code).new(code, "text"), Reply.build(code, "text"), Local.build(code, "text")]
  puts replies.map { |reply| "#{reply.class} #{reply.code} #{reply.text}" }.join(", ")
end

puts Point.new(1, 2).sum
puts kinds.fetch("point").name
