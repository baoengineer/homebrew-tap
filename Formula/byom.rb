class Byom < Formula
  desc "Bring your own model to Claude Code: every model you can sign in to, in one session"
  homepage "https://baoengineer.github.io/byom/"
  version "0.4.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/baoengineer/byom/releases/download/v0.4.3/byom-v0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "7f9aede5c81003e6630b698d8852ff60d2367807a7a6ebd34ebea122282b4a56"
    else
      url "https://github.com/baoengineer/byom/releases/download/v0.4.3/byom-v0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "4821794f6f42d20744435c12abfd4789ba7072913a0450319b53a09b46f1b0cb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/baoengineer/byom/releases/download/v0.4.3/byom-v0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b80939ede074ccbcfd63e8076c7be58ae62505ec914bd344d42eb4271df3da88"
    else
      url "https://github.com/baoengineer/byom/releases/download/v0.4.3/byom-v0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83fcdd4f5adfb1ae5028c88d41479e4a87e1d27bf0e221d26ba114919b6a31a0"
    end
  end

  def install
    bin.install "byom"
  end

  def caveats
    <<~EOS
      byom starts the official Claude Code (`claude`), which you install separately:
        https://code.claude.com/docs/en/setup
      Then: byom login, and byom.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/byom --version")
  end
end
