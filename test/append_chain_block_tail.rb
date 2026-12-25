# A block that ends in a chain of appends to a String answers the String.
def once
  a = yield
  p a
end
def pick(n) = n > 1 ? "q" : nil
s = "x".dup
n = 3
once { s << n.to_s << "," }
once { s << "k" }
once { (s << "a") << "b" }
once { s << 65 << 66 }
once { s << "m#{n}" << pick(2) }
once { @t = +"t"; @t << "1" << "2" }
once { +"new" << "er" << "!" }
once { s.concat("c") << "d" }
once { (s << "e").concat("f") }
once { next s << "g" << "h" if n > 5; s << "i" << "j" }
puts s
def keep = @kept = yield
u = "u".dup
r = keep { u << "v" << "w" }
u << "x"
p r, r.equal?(u), @kept

# ... also where every block answers a String
def twice
  a = yield
  a = yield
  p a.length
end
v = "v".dup
twice { v << n.to_s << "," << "z" }
puts v
