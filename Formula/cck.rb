class Cck < Formula
  desc "Browse, search, resume and delete local Claude Code sessions"
  homepage "https://github.com/YYRise/cc-toolkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.2.2/cck-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "0a08efa4bd59bb22f231d25d7c510841df69b00eaac20f41aee32e3c864fbfb8"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.2.2/cck-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "bc3efbc5a5b562833bb7eb2a94c461d4c33ebbebde3580017520daeb7a443901"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.2.2/cck-v0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f9fe53528cf5b3cef17864ac5041f76fedfb8e0c1e893e24154d6f7211871d1a"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.2.2/cck-v0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5fc25364e3b6c0ced6b78e96270213b9dbff36a5f9bde5149b8f00d8597cf8ad"
    end
  end

  def install
    bin.install "cck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cck --version")
  end
end
