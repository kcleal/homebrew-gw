class Gw < Formula
  desc "Browser for genomic sequencing data and variants"
  homepage "https://github.com/kcleal/gw"
  url "https://github.com/kcleal/gw/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "4f7d2e298d5da168a05f3d9a1c14437f0ac886df87fde7f7a26ea9cfee1d306a"
  license "MIT"
  depends_on "fontconfig"
  depends_on "glfw"
  depends_on "htslib"
  depends_on "icu4c"
  depends_on "zlib"
  uses_from_macos "curl"
  uses_from_macos "ncurses"
  on_linux do
    depends_on "freetype"
    depends_on "mesa"
    depends_on "util-linux"   # libuuid
    depends_on "wayland"
  end

  def install
    system "make", "prep"
    system "make"
    bin.install "gw"
    bin.install ".gw.ini"
  end

  test do
    system bin/"gw", "--version"
  end
end
