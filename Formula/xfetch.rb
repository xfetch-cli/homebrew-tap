class Xfetch < Formula
  desc "A fast, customizable system information fetch tool for the terminal"
  homepage "https://github.com/xfetch-cli/xfetch"
  license "GPL-3.0-only"
  version "1.0.8"

  on_macos do
    on_arm do
      url "https://github.com/xfetch-cli/xfetch/releases/download/v1.0.8/xfetch-1.0.8-aarch64-apple-darwin.tar.gz"
      sha256 "aabca4d2240c9d0e9bf2ae72bfd14c06ce830df060a6a00ac6c3c825c1bba5a9"
    end
    on_intel do
      url "https://github.com/xfetch-cli/xfetch/releases/download/v1.0.8/xfetch-1.0.8-x86_64-apple-darwin.tar.gz"
      sha256 "f5a5d81bafe7b1f10a554bebbe9fc191450f63bbe0adfc26b2a7d41e1bcb0980"
    end
  end

  def install
    bin.install "xfetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfetch --version")
  end
end
