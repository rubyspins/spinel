# TCPSocket.open and the other socket classes' open with a block: spliced by
# the parser for a program that calls one, and reached through the analysis'
# rewrite (desugar_socket_open), which hands it the socket the class's new
# made. CRuby yields the socket, closes it when the block ends any way, and
# answers the block's value. A block argument that is nil when the call runs
# (`TCPSocket.open(host, port, &b)`) leaves the blockless form, which answers
# the socket.
class IO
  def self.__sp_socket_open(io)
    return io unless block_given?
    begin
      yield io
    ensure
      io.close
    end
  end
end
