# An instance of a String subclass is a String as a pattern: split, partition,
# scan, sub, gsub and match take it, where a class with no to_str is a TypeError.
class MyString < String; end
class Holder; def self.m(*a) = MyString.new(*a); end
p "xx".split(MyString.new("x"))
p "a|b".split(MyString.new("|"))
[String, MyString].each { |k| p "1,2,,3".split(k.new(",")) }
p "a,b".split(Holder.m(","), 2)
p "axb".partition(MyString.new("x")), "axb".scan(MyString.new("x"))
p "axb".sub(MyString.new("x"), "-"), "axbx".gsub(MyString.new("x"), "-")
p "axb".match?(MyString.new("x")), "axb".match(MyString.new("x"))[0]
class Plain; end
begin; "a".split(Plain.new); rescue TypeError => e; puts e.message; end
