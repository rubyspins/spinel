# spinel: wasm
# spinel: wasm-int-overflow: promote

class Slots
  def initialize(size)
    @values = Array.new(size, 0)
  end

  def store(index, value)
    @values[index] = value
  end

  def fetch(index)
    @values[index]
  end
end

def wider(value)
  value << 70
end

slots = Slots.new(2)
slots.store(0, wider(1))
puts slots.fetch(0)
puts slots.fetch(1)
