class Cck < Formula
  desc "Browse, search, resume and delete local Claude Code sessions"
  homepage "https://github.com/YYRise/cc-toolkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.2.0/cck-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "d5adf22556564b4d9edf1fcc996b21b4d9f1bea9139c0e2f56388a58577a9986"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.2.0/cck-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "fd4f3c5826f3ac0c17d904757fc00a1fd531e6ad44067bf1f6b7a9778e2cf0c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.2.0/cck-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d0e2115ca3bacc449664333b1430e7a6a5712e4cfa77a8d5821c3b6a4a56440f"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.2.0/cck-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b4c5c68d2540f6901ceb71ea212f0f6cdc43538fce288d5cf6c73757aadc2daf"
    end
  end

  def install
    bin.install "cck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cck --version")
  end
end
