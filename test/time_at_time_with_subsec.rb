# Time.at takes a Time alone or with a zone, and beside a sub-second count
# only a number of seconds.
def try
  p yield
rescue TypeError, ArgumentError => e
  puts "#{e.class}: #{e.message}"
end

T = Time.at(1).utc
BOXED = [T, 1, "x"]

try { Time.at(T, 500000) }
try { Time.at(T, 5, :nsec) }
try { Time.at(T, 5, in: "UTC") }
try { Time.at(*[T, 5]) }
try { Time.at(BOXED[ARGV.size], 5) }
try { Time.at(BOXED[ARGV.size], 0.5, :millisecond) }
try { Time.at(BOXED[ARGV.size + 1], 5).usec }
try { Time.at(BOXED[ARGV.size + 2], 5) }
try { Time.at(T).to_i }
try { Time.at(T, in: "UTC") }
try { Time.at(BOXED[ARGV.size], in: "UTC") }
try { Time.at(1, 500000).usec }
