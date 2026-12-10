class Xfetch < Formula
  desc "A fast, customizable system information fetch tool for the terminal"
  homepage "https://github.com/xfetch-cli/xfetch"
  license "GPL-3.0-only"
  version "1.0.7"

  on_macos do
    on_arm do
      url "https://github.com/xfetch-cli/xfetch/releases/download/v1.0.7/xfetch-1.0.7-aarch64-apple-darwin.tar.gz"
      sha256 "c271f09ae73adae991820bd660487fcba5d33fa6b5d145e61081d88cd603884a"
    end
    on_intel do
      url "https://github.com/xfetch-cli/xfetch/releases/download/v1.0.7/xfetch-1.0.7-x86_64-apple-darwin.tar.gz"
      sha256 "cbf9bc9bbea7ab2046044ceb1489b65ae1da2878e0badacc3323aec86289ec9f"
    end
  end

  def install
    bin.install "xfetch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xfetch --version")
  end
end
