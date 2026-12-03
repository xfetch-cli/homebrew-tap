class Xfetch < Formula
  desc "A fast, customizable system information fetch tool for the terminal"
  homepage "https://github.com/xfetch-cli/xfetch"
  license "GPL-3.0-only"
  version "1.0.5"

  on_macos do
    on_arm do
      url "https://github.com/xfetch-cli/xfetch/releases/download/v1.0.5/xfetch-1.0.5-aarch64-apple-darwin.tar.gz"
      sha256 "3cf740247a768fa0fe607967b5552f158746c330b74ea8b8aeec8f8772107180"
    end
    on_intel do
      url "https://github.com/xfetch-cli/xfetch/releases/download/v1.0.5/xfetch-1.0.5-x86_64-apple-darwin.tar.gz"
      sha256 "a649b297e78311e03fadeeb0732528ed1d9f10ece7353f720e1ce15c0c4c716e"
    end
  end

  def install
    bin.install "xfetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfetch --version")
  end
end
