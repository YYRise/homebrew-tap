class Cck < Formula
  desc "Browse, search, resume and delete local Claude Code sessions"
  homepage "https://github.com/YYRise/cc-toolkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.7/cck-v0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "235541d618e797f3626069f63c6c3c5a22c1e0db539dfae5c085f811fe161c78"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.7/cck-v0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "170542276fd28d76e207ccae7672253c9307bac2b8d0fa0c6096c4b49b161816"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.7/cck-v0.1.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "472a14e90c984c2d4ade313820883de05bffe5d7b29367a33c5b9642e80ba710"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.7/cck-v0.1.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d93ba500f221416c90f1a691734f4665d1b6703f938967dd8b5080e75bd1ec5e"
    end
  end

  def install
    bin.install "cck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cck --version")
  end
end
