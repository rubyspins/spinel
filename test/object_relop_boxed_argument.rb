# A class's own comparison operators that answer an object, given a value of
# unknown type: the answer is that object, not the builtin comparison's bool.
class Expr
  attr_reader :sql

  def initialize(sql) = @sql = sql
  def <(value) = Expr.new("#{@sql} < #{value.inspect}")
  def <=(value) = Expr.new("#{@sql} <= #{value.inspect}")
  def >(value) = Expr.new("#{@sql} > #{value.inspect}")
  def >=(value) = Expr.new("#{@sql} >= #{value.inspect}")
  def |(other) = Expr.new("(#{@sql}) OR (#{other.sql})")
end

def pick(n) = ["b", nil, 3, 1.5][n]
def below(value) = Expr.new("a") < value
def either(value) = (Expr.new("a") <= value) | (Expr.new("c") >= value)

4.times { |n| puts below(pick(n)).sql, either(pick(n)).sql }
puts (Expr.new("a") > pick(0)).sql
p 1 < 2, pick(2) < 5
