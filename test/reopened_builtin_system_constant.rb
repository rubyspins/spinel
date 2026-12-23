# A bare constant in a reopened Process or Socket that the program defines at the
# top level too: the builtin's own where this system has it, else the program's.
require "socket"
CLOCK_UPTIME_RAW = 7
CLOCK_MONOTONIC = 3000
RLIMIT_NOFILE = "mine"
AF_CCITT = 8
AF_NOWHERE = 9
module Process
  X = CLOCK_UPTIME_RAW
  def self.uptime = CLOCK_UPTIME_RAW
  def self.monotonic = CLOCK_MONOTONIC + 1
  def self.limit = RLIMIT_NOFILE
  def self.asked = defined?(CLOCK_MONOTONIC)
  def self.now = Process.clock_gettime(CLOCK_MONOTONIC).class
end
class Socket
  def self.pair = [AF_CCITT, AF_NOWHERE]
  def self.ccitt?(n) = n == AF_CCITT ? "yes" : "no"
end
uptime = defined?(Process::CLOCK_UPTIME_RAW) ? Process::CLOCK_UPTIME_RAW : 7
ccitt = defined?(Socket::AF_CCITT) ? Socket::AF_CCITT : 8
p Process.uptime == uptime, Process::X == uptime
p Process.monotonic == Process::CLOCK_MONOTONIC + 1, Process.limit == Process::RLIMIT_NOFILE
p Process.asked, Process.now
p Socket.pair == [ccitt, 9], Socket.ccitt?(ccitt), Socket.ccitt?(-1)
p CLOCK_UPTIME_RAW, CLOCK_MONOTONIC, RLIMIT_NOFILE, AF_CCITT
