class Coxswain < Formula
  desc "Norton Commander style file manager with Everything-speed search"
  homepage "https://github.com/mwo-dk/coxswain"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.2.0/coxswain-terminal-v3.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "e1c8333997633e39810c4870f0c49c5efdea69631297483773c5864c8b462aef"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.2.0/coxswain-terminal-v3.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "826ef8ad1e98746e023a3d747809f31c784156e7cddb3b06bf80bdc4145fadf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.2.0/coxswain-terminal-v3.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "968c9a7fe15a67e83e5d6bbae2bcb0b2e1ebe11d8671b888ae10217b8235cfff"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.2.0/coxswain-terminal-v3.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ca34ccf64727b1eb8ac1ba05c6339e26357a4074daef4de0871c2e25d3095293"
    end
  end

  def install
    bin.install "coxswain", "cox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coxswain --version")
  end
end
