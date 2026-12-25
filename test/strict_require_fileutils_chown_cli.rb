# spinel: not-cruby -- exercises --strict-require: FileUtils.chown looks a name up without the program requiring "etc"
require "tmpdir"

dir = File.join(Dir.tmpdir, "spinel_strict_chown_#{Process.pid}")
Dir.mkdir(dir)
begin
  rb = File.join(dir, "chown.rb")
  File.write(rb, <<~'RUBY')
    require "fileutils"
    begin
      FileUtils.chown("no-such-user-xyz", nil, [])
    rescue ArgumentError => e
      puts e.message
    end
  RUBY
  bin = File.join(dir, "chown")
  ok = system("bin/spinel", "--strict-require", "-o", bin, rb, out: File::NULL, err: File::NULL)
  puts "build=#{ok}"
  puts IO.popen([bin], &:read) if ok
ensure
  Dir.children(dir).each { |f| File.delete(File.join(dir, f)) }
  Dir.rmdir(dir)
end
