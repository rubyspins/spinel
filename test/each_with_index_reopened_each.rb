class Array
  def each
    i = 0
    while i < size
      puts "arr #{yield(self[i]).inspect}"
      i += 1
    end
    self
  end
end
[1, 2].each_with_index { |x, i| x * 10 + i }
