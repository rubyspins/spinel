# HTTPResponse#error! constructs the concrete exception class for each
# response family (including plain HTTPError for 1xx / unknown) without
# dynamic klass.new widening unrelated two-argument initializers.
require "net/http"

class Pair
  attr_reader :a, :b

  def initialize(a, b)
    @a = a
    @b = b
  end

  def sum = @a + @b
end

ESCAPED = [Pair]

class CustomHTTPError < Net::HTTPError
end

class CustomResponse < Net::HTTPResponse
  def error_type = CustomHTTPError
end

responses = [
  CustomResponse.new("1.1", "499", "Custom"),
  Net::HTTPUnknownResponse.new("1.1", "600", "Custom"),
  Net::HTTPFound.new("1.1", "302", "Found"),
  Net::HTTPNotFound.new("1.1", "404", "Not Found"),
  Net::HTTPInternalServerError.new("1.1", "500", "Boom"),
]

responses.each do |res|
  begin
    res.value
  rescue Net::ProtocolError => e
    p [res.error_type, e.class, e.message, e.response.equal?(res)]
  end
end

puts Pair.new(19, 23).sum
puts ESCAPED.map(&:name).join(",")
