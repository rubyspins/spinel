# A literal nil given to `[]` on a boxed Struct or Data class fills a member
# whose other values are of one type.
Pair = Data.define(:x, :y)
Int = Struct.new(:v, :w)
Str = Struct.new(:v, :w)
Flo = Struct.new(:v, :w)
Sym = Struct.new(:v, :w)
Bool = Struct.new(:v, :w)
Ary = Struct.new(:v, :w)
Hsh = Struct.new(:v, :w)

d = [Pair, 0][0]
p d[3, 4]
w = d["x", nil]
p [w.x, w.y, w.y.nil?]

i = [Int, 0][0]
p i[1, 2], i[nil, 3], i[4, nil]
s = [Str, 0][0]
p s["a", "b"], s[nil, "c"], s["d", nil]
f = [Flo, 0][0]
p f[1.5, 2.5], f[nil, 3.5], f[4.5, nil]
y = [Sym, 0][0]
p y[:a, :b], y[nil, :c], y[:d, nil]
b = [Bool, 0][0]
p b[true, false], b[nil, true], b[false, nil]
a = [Ary, 0][0]
p a[[1], [2]], a[nil, [3]], a[[4], nil]
h = [Hsh, 0][0]
p h[{ a: 1 }, { b: 2 }], h[nil, { c: 3 }], h[{ d: 4 }, nil]
