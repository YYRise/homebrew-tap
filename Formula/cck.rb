class Cck < Formula
  desc "Browse, search, resume and delete local Claude Code sessions"
  homepage "https://github.com/YYRise/cc-toolkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.11/cck-v0.1.11-aarch64-apple-darwin.tar.gz"
      sha256 "991ea71954e1ddaa22f7241f902b0bccb3b3191b4263602b299878b876f1dd59"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.11/cck-v0.1.11-x86_64-apple-darwin.tar.gz"
      sha256 "bf288eb639123dad34aca592394854e06bb2bd75cb978adfaba7bf1f7d4d031a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.11/cck-v0.1.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d4bc0e3376bc6327df38f1027bc02bb7a71f80a4f38d07eae72c86dc8c3a5380"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.11/cck-v0.1.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "910bcf5e19051e8fdcca08c4efc1571c6a7d78fe873251f9ffcb7f8529d16c2f"
    end
  end

  def install
    bin.install "cck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cck --version")
  end
end
