class SigilAi < Formula
  desc "TUI-first Rust AI coding agent"
  homepage "https://github.com/JimmyDaddy/sigil"
  version "0.0.1-alpha.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JimmyDaddy/sigil/releases/download/v0.0.1-alpha.6/sigil-0.0.1-alpha.6-aarch64-apple-darwin.tar.gz"
      sha256 "9a4a2965313448109d9d9c135c674a09e4c13ea51de99852b106f92e2baee251"
    end

    on_intel do
      url "https://github.com/JimmyDaddy/sigil/releases/download/v0.0.1-alpha.6/sigil-0.0.1-alpha.6-x86_64-apple-darwin.tar.gz"
      sha256 "dd2913ce3024979c4f35c16b86048fd23bba49b4cd2090cd844db26393dacf27"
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
