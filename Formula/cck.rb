class Cck < Formula
  desc "Browse, search, resume and delete local Claude Code sessions"
  homepage "https://github.com/YYRise/cc-toolkit"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.10/cck-v0.1.10-aarch64-apple-darwin.tar.gz"
      sha256 "654cf83e7b9956b9b3be96c9367431057bd851db0d9ddbbd17ce58bd096dba26"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.10/cck-v0.1.10-x86_64-apple-darwin.tar.gz"
      sha256 "812293ef7c5e876817811708b127ae00241e7145345d1e14715db0f7c8ed6738"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.10/cck-v0.1.10-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8e422a925ffc2e373b25048db06b7f7c686d4fbdd66dfda1e607e662a9f6419a"
    end
    on_intel do
      url "https://github.com/YYRise/cc-toolkit/releases/download/v0.1.10/cck-v0.1.10-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d0f4d53e0e9b2fe9de24ea460dd90a517412348cd45871a3773df5098414461f"
    end
  end

  def install
    bin.install "cck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cck --version")
  end
end
