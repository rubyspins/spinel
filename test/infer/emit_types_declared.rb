class Box
  attr_reader :value
  def initialize(value) = @value = value
  def unused(x) = x.to_s
end
p Box.new(1).value, Box.new("a").value
