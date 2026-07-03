class Zmac < Formula
  desc "Z-80 macro cross-assembler"
  homepage "https://48k.ca/zmac.html"
  # Upstream publishes no tags or releases, so pin a specific commit.
  # This commit is from 2024-02-29; the program still self-reports its
  # version as "18oct2022" because upstream never bumped the string.
  url "https://github.com/gp48k/zmac/archive/050bbb1f9c608693d53b8827b991b5a9edc97a6b.tar.gz"
  version "2024.02.29"
  sha256 "48a351311201f0fdee726d2d0056be701d68a187409cd2704b0e8e6a85c4c1e4"
  license "CC0-1.0"
  head "https://github.com/gp48k/zmac.git", branch: "master"

  depends_on "bison" => :build

  def install
    # Upstream's doc.inl generation is not parallel-safe (see the FIXME in
    # src/Makefile); Homebrew otherwise injects MAKEFLAGS=-j, which races.
    ENV.deparallelize

    # A command-line assignment overrides the Makefile's hard-coded CC=gcc,
    # so Homebrew's chosen compiler wins (macOS `gcc` is a clang shim anyway).
    # Pin the C standard to gnu17: the sources use K&R declarations that a
    # future clang defaulting to C23 would reject.
    system "make", "-C", "src",
           "CC=#{ENV.cc}",
           "CFLAGS=-std=gnu17 -O2"

    bin.install "src/zmac"
    man1.install "src/zmac.1"
    doc.install "src/doc.txt"
  end

  test do
    # zmac is column-sensitive: opcodes must not begin in column 1.
    (testpath/"hello.asm").write "\torg 0\n\tld a,1\n\tret\n"
    system bin/"zmac", "hello.asm"
    assert_path_exists testpath/"zout/hello.cim"
  end
end
