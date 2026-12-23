# The socket classes' open with a block yields the socket, closes it when the
# block ends any way, and answers the block's value.
require "socket"
require "tmpdir"

server = TCPServer.open("127.0.0.1", 0)
port = server.addr[1]

kept = nil
answer = TCPSocket.open("127.0.0.1", port) do |s|
  kept = s
  peer = server.accept
  s.write "ping\n"
  line = peer.gets
  peer.close
  line
end
p answer, kept.class, kept.closed?

p TCPSocket.open("127.0.0.1", port) { |s| kept = s; break :left }
p kept.closed?

begin
  TCPSocket.open("127.0.0.1", port) { |s| kept = s; raise ArgumentError, "inside" }
rescue ArgumentError => e
  p e.message, kept.closed?
end

p TCPSocket.open("127.0.0.1", port) { |s| s.close; :closed_in_block }

def connect(port, &blk) = TCPSocket.open("127.0.0.1", port, &blk)
p connect(port) { |s| s.closed? }
plain = connect(port)
p plain.class, plain.closed?
plain.close

p TCPServer.open("127.0.0.1", 0) { |s| s.addr[1] > 0 }
p UDPSocket.open { |s| s.class }
p Socket.open(Socket::AF_INET, Socket::SOCK_STREAM) { |s| s.class }

path = File.join(Dir.tmpdir, "spinel_socket_open_block_#{Process.pid}.sock")
UNIXServer.open(path) do |listener|
  UNIXSocket.open(path) { |s| s.puts "over unix" }
  peer = listener.accept
  p peer.gets
  peer.close
end
File.delete(path)
server.close
