## RubyInstaller-4.1.0-1 - 2026-12-26

This is the first release based on ruby-4.1.x: https://www.ruby-lang.org/en/news/2026/12/25/ruby-4-1-0-released/

### Changes in addition to above release notes.

- Enable YJIT on Windows (mingw + mswin) [rubyinstaller2-packages#29](https://github.com/oneclick/rubyinstaller2-packages/pull/29)
- String, Array and MatchData can now be 2GiB or longer.
  Most C extensions work with this change, but should be updated to use `rb_len_t` type instead of `long` to also support sizes > 2GiB.
  All stdlib gems, nokogiri-1.19.7, google-protobuf-4.38.0.rc.1, pg-1.17.1 are compatible already.
  [Feature #22400](https://bugs.ruby-lang.org/issues/22400)
- Store 63 bit integer values as 8-byte immediate Fixnum VALUE, like on other 64 bit systems.
  Ruby < 4.1 stores only 31 bit, like on a 32 bit system.
  Bigger integers are stored on the heap and are slower.
- Enable Happy Exeballs v2 and hostname resolving in a dedicated thread on MINGW. [#19921⁠](https://github.com/ruby/ruby/pull/19921)
- Share one thread/ractor scheduler between POSIX and Windows.
  This fixes various issues with Ractor on Windows and allows true parallel execution on Windows.
  [ruby#18552](https://github.com/ruby/ruby/pull/18552)
