class SigilAi < Formula
  desc "Rust AI coding agent with Desktop and TUI experiences"
  homepage "https://github.com/JimmyDaddy/sigil"
  version "0.0.1-beta.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JimmyDaddy/sigil/releases/download/v0.0.1-beta.8/sigil-0.0.1-beta.8-aarch64-apple-darwin.tar.gz"
      sha256 "4884f718df3c5d0fc9321f2cf6d07feb3024beb14739d2004d2cca8c400e5fd5"
    end

    on_intel do
      url "https://github.com/JimmyDaddy/sigil/releases/download/v0.0.1-beta.8/sigil-0.0.1-beta.8-x86_64-apple-darwin.tar.gz"
      sha256 "f5c14e8d34bdf3ebcc7e867d1d0ce70910582d51f7f006a9d0fcdfea4c0c95af"
    end
  end

  def install
    bin.install "sigil"
    if File.exist?("sigil-orchestration-rollout-v1.json")
      bin.install "sigil-orchestration-rollout-v1.json"
    end
  end

  test do
    assert_match "sigil #{version}", shell_output("#{bin}/sigil --version")
  end
end
