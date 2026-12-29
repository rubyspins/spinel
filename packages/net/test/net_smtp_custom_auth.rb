# Net::SMTP::Response#exception_class remains intact, custom Authenticator
# subclasses registered via auth_type still work, and constructing responses
# or authenticators does not widen unrelated one-argument initializers.
require "net/smtp"

class CustomAuth < Net::SMTP::Authenticator
  auth_type :custom_test

  def auth(user, secret)
    finish("AUTH CUSTOM #{user}:#{secret}")
  end
end

class Box
  attr_reader :n

  def initialize(n)
    @n = n
  end

  def tripled = @n * 3
end

ESCAPED = [Box]

server = TCPServer.new("127.0.0.1", 0)
port = server.addr[1]

t = Thread.new do
  c = server.accept
  seen = []
  c.write "220 ready\r\n"
  while (line = c.gets)
    seen << line.chomp
    case line
    when /\AEHLO/ then c.write "250-fake.example\r\n250 AUTH CUSTOM-TEST\r\n"
    when /\AAUTH/ then c.write "235 ok\r\n"
    when /\AQUIT/ then c.write "221 bye\r\n"; break
    end
  end
  c.close
  seen
end

Net::SMTP.start("127.0.0.1", port, "client.example", "alice", "tok", :custom_test, tls: false, starttls: false) do |smtp|
  p smtp.capable_auth_types
end

p t.value
p Net::SMTP::Response.parse("450 busy\n").exception_class
p Net::SMTP::Response.parse("500 syntax\n").exception_class
p Net::SMTP::Response.parse("535 auth\n").exception_class
p Net::SMTP::Response.parse("550 fatal\n").exception_class
p Net::SMTP::Response.parse("650 unknown\n").exception_class
puts Box.new(14).tripled
puts ESCAPED.map(&:name).join(",")

class CustomSMTPError < Net::SMTPFatalError
end

class CustomReply < Net::SMTP::Response
  def exception_class = CustomSMTPError
end

class CheckSMTP < Net::SMTP
  def check_reply(reply)
    check_response(reply)
  end
end

begin
  CheckSMTP.new("localhost").check_reply(CustomReply.new("550", "550 custom"))
rescue Net::SMTPFatalError => err
  p err.class
end
