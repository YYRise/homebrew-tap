class Cck < Formula
  desc "Browse, search, resume and delete local Claude Code sessions"
  homepage "https://github.com/YYRise/cc-toolkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.9/cck-v0.1.9-aarch64-apple-darwin.tar.gz"
      sha256 "3893be3d35a6662f59b152906ee43dd657d1620660458be1c0b81a55b0edcd34"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.9/cck-v0.1.9-x86_64-apple-darwin.tar.gz"
      sha256 "2058d45e084e0e75afd701ec71ed7c193e1a123f66364d0d0d76bf6ef8d143a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.9/cck-v0.1.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "318750b995498e96c3a84e23a1c85b7fea3c94e90d899416628677c1a204149e"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.9/cck-v0.1.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "89850864dba1dbf2f4b321544ffeea6fb17398441206501aa611e35ad81ccf6a"
    end
  end

  def install
    bin.install "cck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cck --version")
  end
end
