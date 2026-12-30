# The rows of a table a seed declares Array[Array[String]] are built at the seed's kind. What a program hands a C
# extension is widened to the general Array where it is made, and a call on an unknown value may reach a row here. The
# widening took the row's `[]` and the seed took it back, each round: 128 rounds, and types that never settled.
# spinel: rbs-seed-check
require "sqlite3"
class Round
  def initialize = @calls = Array.new(4) { [] }
  def call(seat, text)
    keep(@calls[seat], text)
  end
  def line(seat) = ["hand", *@calls[seat]].join(",")

  private

  def keep(calls, text)
    place = text.end_with?("+") ? calls.index(text.chop) : nil
    place.nil? ? calls << text : calls[place] = text
  end
end
db = SQLite3::Database.new(":memory:")
db.execute("create table t (a text)")
round = Round.new
round.call(1, "m1")
round.call(1, "m1+")
round.call(2, "p3")
db.execute("insert into t values (?)", [round.line(1)])
p db.execute("select a from t")
p round.line(2)
