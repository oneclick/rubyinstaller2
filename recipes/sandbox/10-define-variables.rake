self.unpackdirmgw = unpack_task.unpackdirmgw
self.thisdir = "recipes/sandbox"
self.sandboxdir = "#{thisdir}/#{package.packagenameverarch}"
self.import_files = {}
self.sandboxfiles = []
self.ssl_dir = case
  when package.rubyver2 < "3.4"
    "bin/etc/ssl"
  else
    "lib/ruby/#{package.rubylibver}/etc/ssl"
end
self.fiddle_so_path = case
  when ["3.4"].include?(package.rubyver2)
    "lib/ruby/#{package.rubylibver}/#{package.ruby_arch}/fiddle.so"
  when ["4.0"].include?(package.rubyver2)
    "lib/ruby/gems/#{package.rubylibver}/extensions/#{package.ruby_arch}/#{package.rubylibver}/fiddle-1.1.8/fiddle.so"
  when ["4.1"].include?(package.rubyver2)
    "lib/ruby/gems/#{package.rubylibver}/extensions/#{package.ruby_arch}/#{package.rubylibver}/fiddle-1.1.9/fiddle.so"
end
