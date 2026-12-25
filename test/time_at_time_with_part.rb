# Time.at beside a part of a second takes a number of seconds: a Time there is
# CRuby's TypeError, where a Time alone, or with in: alone, is copied.
def try
  p yield
rescue TypeError, ArgumentError => e
  puts "#{e.class}: #{e.message}"
end

def pick(n) = [Time.at(5), 5, nil, "x", 1.5][n]

t = Time.at(5)
unit = [:millisecond, 0][0]
try { Time.at(t).to_f }
try { Time.at(t, in: "+09:00").to_f }
try { Time.at(t, 500_000) }
try { Time.at(t, 500, :millisecond) }
try { Time.at(t, 500, unit) }
try { Time.at(t, 1, in: "+09:00") }
try { Time.at(t, 1, [:fortnight, 0][0]) }
try { Time.at(*[t, 500_000]) }
try { Time.at(5, 500_000).to_f }
try { Time.at(5, 500, :millisecond).to_f }
try { Time.at(5, 500_000, in: "+09:00").to_f }
5.times { |n| try { Time.at(pick(n), 500_000).to_f } }
5.times { |n| try { Time.at(pick(n)).to_f } }

# the second argument runs before the first is refused
try { Time.at((puts "a"; t), (puts "b"; 2)) }
