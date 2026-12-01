class Byom < Formula
  desc "Bring your own model to Claude Code: every model you can sign in to, in one session"
  homepage "https://baoengineer.github.io/byom/"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/baoengineer/byom/releases/download/v0.5.0/byom-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "b4077bf6ce1f5d7f7997c6dd396578ef4ca9e65dfa413428a0969014cadf2897"
    else
      url "https://github.com/baoengineer/byom/releases/download/v0.5.0/byom-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "096120876b65916f29085318c5443753737b476afb99ead711587d47412564c3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/baoengineer/byom/releases/download/v0.5.0/byom-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa7ed602a5d61539a40c7a999e272555577252a9fe8039a5c33e28d47ed2ddc9"
    else
      url "https://github.com/baoengineer/byom/releases/download/v0.5.0/byom-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "940dc138334467d81e405fd05668146f23d473e0222be0fe8d51f6ca36fd8057"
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
