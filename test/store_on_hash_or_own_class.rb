# `store` on a value that is a Hash or an object of a class with a `store` of its own.
class Shelf
  def store(name, scope:, who: "nobody") = p([name, scope, who])
end
table = {}
[Shelf.new, table].each { |thing| thing.store(:row, scope: "y") }
p table
