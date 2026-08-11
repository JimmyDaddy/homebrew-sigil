class SigilAi < Formula
  desc "Rust AI coding agent with Desktop and TUI experiences"
  homepage "https://github.com/JimmyDaddy/sigil"
  version "0.0.1-beta.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JimmyDaddy/sigil/releases/download/v0.0.1-beta.4/sigil-0.0.1-beta.4-aarch64-apple-darwin.tar.gz"
      sha256 "ff1c493d5455f56afe59be9de6f3d17e5de0a3a68c11296e3ba1830c65bacdef"
    end

    on_intel do
      url "https://github.com/JimmyDaddy/sigil/releases/download/v0.0.1-beta.4/sigil-0.0.1-beta.4-x86_64-apple-darwin.tar.gz"
      sha256 "0d4f5147a386bf47466b6292ebf0bbcbc40461beaf344773fbccdc68f8d418ff"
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
