class Cck < Formula
  desc "Browse, search, resume and delete local Claude Code sessions"
  homepage "https://github.com/YYRise/cc-toolkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.8/cck-v0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "5ee1a20604e4e9d71d8d08a0d3822f45560d96fb6150aebd436152fd315f44f9"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.8/cck-v0.1.8-x86_64-apple-darwin.tar.gz"
      sha256 "2b1e5a7a29efcea362048aea3c9250ddc6e234c478189ebdf38030e516a7672d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.8/cck-v0.1.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7643dbff1936f4244b0990b68afc9413f35573b9cafc21efea0fc03092a1df4b"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.8/cck-v0.1.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "477e4720cc8f3d1640987255191db42175919942b3f04b3caf70a1d9230a4dee"
    end
  end

  def install
    bin.install "cck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cck --version")
  end
end
