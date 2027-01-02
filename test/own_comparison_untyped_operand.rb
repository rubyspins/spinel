# A class's own comparison operators with an operand no type is known for.
class Expr
  attr_reader :sql
  def initialize(sql) = @sql = sql
  def <(other) = Expr.new("#{@sql} < #{other}")
  def >(other) = Expr.new("#{@sql} > #{other}")
  def <=(other) = Expr.new("#{@sql} <= #{other}")
  def >=(other) = Expr.new("#{@sql} >= #{other}")
end
def shown(condition) = condition.is_a?(Expr) ? condition.sql : "other #{condition}"
values = [1, "x"]
values.each do |v|
  puts shown(Expr.new("a") < v), shown(Expr.new("a") > v), shown(Expr.new("a") <= v), shown(Expr.new("a") >= v)
end
puts shown(Expr.new("a") < values[0])
