class Cck < Formula
  desc "Browse, search, resume and delete local Claude Code sessions"
  homepage "https://github.com/YYRise/cc-toolkit"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.6/cck-v0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "9cd3823f6a9c91279cb80e1261c5bd62cecf3b652aee5b558563d3279b43e7a7"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.6/cck-v0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "5906717dd466854944c910f13a726b79804dfe14e7b9fb9968293b5c1bc9a83f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.6/cck-v0.1.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "374a38aac5be3a16d9a475ce9c5e795ff7e86be03aa9bd2acb383b78817bf3d6"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.6/cck-v0.1.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "68fa370c0bd51c94acdb360e2184bd72940cce15950599db59014892e41634f6"
    end
  end

  def install
    bin.install "cck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cck --version")
  end
end
