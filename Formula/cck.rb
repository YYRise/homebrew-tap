class Cck < Formula
  desc "Browse, search, resume and delete local Claude Code sessions"
  homepage "https://github.com/YYRise/cc-toolkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.2.1/cck-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "f971bd97ecdb5f51095f18bff071e6c55a15b18d081681e13586f1a5ec797688"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.2.1/cck-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "022a48067e2dc565267170c871b5ba5c226355d385e4f386249735f98586c5e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.2.1/cck-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8854342d711c63fa92044ddd3cdc34ca07ac27d97bf3e6bac961074c78cb6d22"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.2.1/cck-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "999dbd82cf767a680f9f565a961e6754c926359fb4d17595b057cf4ec727d5e9"
    end
  end

  def install
    bin.install "cck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cck --version")
  end
end
