# OpenSSL.comparison_string stays private and returns String across
# String, String subclass, and private-#to_str inputs without widening
# OpenSSL::Digest::Crypto.sha256_hex.
require "openssl"

class SecretBytes
  def initialize(text) = @text = text
  private def to_str = @text
end

class SubString < String
  def to_s = "wrong"
  def to_str = "wrong"
end

p OpenSSL.respond_to?(:comparison_string)
p OpenSSL::Digest::SHA256.hexdigest("hello")
p OpenSSL::Digest::SHA256.hexdigest(SecretBytes.new("hello"))
p OpenSSL::Digest::SHA256.hexdigest(SubString.new("hello"))
p OpenSSL.fixed_length_secure_compare(SubString.new("abc"), SecretBytes.new("abc"))
