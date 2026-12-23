# extract_test.rb -- extract.rb's library support, on spec trees written here.
# Each extracted program is run by CRuby, as run.sh's oracle runs it.
require "fileutils"
require "open3"
require "rbconfig"
require "tmpdir"

EXTRACT = File.join(__dir__, "extract.rb")
SPEC = <<~'RUBY'
  require_relative '../../spec_helper'
  require 'digest'
  require_relative 'shared/constants'

  describe "Demo" do
    before :each do
      @value = Demo::BYTES
    end

    quarantine! do
      it "never runs" do
        1.should == 2
      end
    end

    it "keeps the setup after a quarantined block" do
      @value.encoding.should == Encoding::BINARY
      @value.should == Digest::MD5.digest("")
    end

    it "loads what a helper file requires" do
      Demo.host.should == "127.0.0.1"
      StringIO.new("a").read.should == "a"
    end
  end
RUBY
CONSTANTS = <<~'RUBY'
  # encoding: binary
  require 'stringio'
  module Demo
    BYTES = "\324\035\214\331\217\000\262\004\351\200\t\230\354\370B~"
    def self.host = platform_is(:windows) ? "localhost" : "127.0.0.1"
  end
RUBY

def check(what, ok) = ok || abort("rubyspec-extract-test: FAIL (#{what})")

# extract(dir, suite): the programs the suite's spec extracts to
def extract(dir, suite)
  spec = File.join(dir, suite)
  out = File.join(dir, "out", suite)
  FileUtils.mkdir_p(File.join(spec, "shared"))
  File.write(File.join(spec, "demo_spec.rb"), SPEC)
  File.write(File.join(spec, "shared/constants.rb"), CONSTANTS)
  check("extract.rb on #{suite}", system(RbConfig.ruby, EXTRACT, spec, out, out: File::NULL))
  Dir[File.join(out, "*.rb")].sort
end

Dir.mktmpdir("rubyspec-extract-") do |dir|
  programs = extract(dir, "library/demo")
  check("a quarantined example was extracted", programs.size == 2)
  programs.each do |program|
    log, = Open3.capture2e(RbConfig.ruby, program)
    check("#{File.basename(program)}: #{log}", log.lines.last == "MSPEC-DONE pass=2 fail=0\n")
    check("requires repeated or missing", File.read(program).scan(/^require "(.*)"$/).flatten == %w[digest stringio])
  end
  # (under a folder named library too, as a checkout may be)
  %w[core/demo library/checkout/core/demo].each do |suite|
    check("a spec of #{suite} got a require", extract(dir, suite).none? { |f| File.read(f).match?(/^require /) })
  end
end
puts "rubyspec-extract-test: pass"
