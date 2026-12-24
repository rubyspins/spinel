#!/bin/sh
# N classes of eight methods each under a small test library: hooks kept in
# arrays and run with `example.instance_exec(&hook)`, an example that takes
# another's instance variables by their run-time names, and a matcher made by
# method_missing that keeps a name built as "#{...}?" and sends it later. The
# copied variables made every hook a Symbol made at run time (psb_ivar_untraced)
# and the kept name one of any spelling (dsend_ends), so each was a send of
# every method name of the program, whose `method` arm bound a Method of each
# name again. "plain" is the same program with neither to follow: the hooks
# are called, and the name is built where it is sent. The kept program's work
# stays near the plain one's.
N=${1:-10}
P=0
case "$N" in *plain) P=1; N=${N% plain};; esac
awk -v N="$N" -v plain="$P" 'BEGIN {
  print "class Example"
  print "  def take(other)"
  print "    other.instance_variables.each do |name|"
  print "      instance_variable_set(name, other.instance_variable_get(name))"
  print "    end"
  print "  end"
  print "  def method_missing(name, *args)"
  print "    predicate = predicate_of(name.to_s)"
  print "    return super unless predicate"
  print "    Predicate.new(name.to_s, predicate, args)"
  print "  end"
  print "  def respond_to_missing?(name, priv = false) = name.to_s.start_with?(\"be_\") || super"
  if (plain) print "  def predicate_of(name) = name.start_with?(\"be_\") ? name[3..] : nil"
  else print "  def predicate_of(name) = name.start_with?(\"be_\") ? \"#{name[3..]}?\" : nil"
  print "end"
  print "class Predicate"
  print "  def initialize(name, predicate, args)"
  print "    @name = name"
  print "    @predicate = predicate"
  print "    @args = args"
  print "  end"
  if (plain) print "  def matches?(actual) = actual.public_send(\"#{@predicate}?\", *@args) ? true : false"
  else print "  def matches?(actual) = actual.public_send(@predicate, *@args) ? true : false"
  print "end"
  print "class Group"
  print "  attr_reader :befores"
  print "  def initialize = @befores = []"
  print "  def before(&block) = add(block)"
  print "  def add(block) = @befores << block"
  print "end"
  print "class Runner"
  print "  def run(example, hooks)"
  print "    hooks.each do |hook|"
  if (plain) print "      hook.call"
  else print "      example.instance_exec(&hook)"
  print "    end"
  print "    example"
  print "  end"
  print "end"
  for (i = 0; i < N; i++) {
    printf "class Thing%d\n", i
    printf "  def ready%d? = true\n", i
    for (j = 0; j < 7; j++) printf "  def part%d_%d = %d\n", i, j, j
    print "end"
  }
  print "group = [Group.new, 1][0]"
  print "group.before { @seen = 1 }"
  print "state = Runner.new.run(Example.new, group.befores)"
  print "example = Example.new"
  print "example.take(state)"
  printf "things = ["
  for (i = 0; i < N; i++) printf "%sThing%d.new", i ? ", " : "", i
  print "]"
  print "p example.be_ready0.matches?(things[0])"
  for (i = 0; i < N; i++) printf "p things[%d].part%d_3\n", i, i
}'
