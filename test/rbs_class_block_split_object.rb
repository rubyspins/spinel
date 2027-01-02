# `tell` is a builtin's name (IO#tell), and a module has a method of it that
# yields an Array. A block call of it on an object of a class with a `tell` of
# its own is no call of the module's: its block takes a String, as declared.
module News
  def self.tell
    news = []
    yield news
    news.each(&:call)
  end
end

module Words
  #: (String) -> String
  def self.shout(language) = language.upcase
end

class Log
  def tell(id) = puts(yield("en#{id}"))
end

class Members
  def initialize(log) = @log = log

  def telling(&block) = News.tell(&block)

  def leave(id)
    telling { |news| news << -> { @log.tell(id) { |language| Words.shout(language) } } }
  end

  # (a block kept and run with another self reads `@log` of a self known only then)
  def keep(id) = @kept = proc { @log.tell(id) { |language| Words.shout(language) } }
  def run_on(other) = other.instance_exec(&@kept)
end

members = Members.new(Log.new)
members.leave(1)
members.keep(2)
members.run_on(members)
members.run_on(Members.new(Log.new))
