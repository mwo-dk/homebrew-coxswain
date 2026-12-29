class Coxswain < Formula
  desc "Norton Commander style file manager with Everything-speed search"
  homepage "https://github.com/mwo-dk/coxswain"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.3.0/coxswain-terminal-v3.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "3caf6b8ef998cf2073d245ca5db52de8a3924e26c092334f0bbd488c237063cf"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.3.0/coxswain-terminal-v3.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "9c3d92823dfcb9cd8970684f970ed1d9162eb3b2b6c5123658b412cebfca6f44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.3.0/coxswain-terminal-v3.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6b58abe9c9260460b7d83305a83b4c69a0a68271944d50b08d0f386dc4f9c394"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.3.0/coxswain-terminal-v3.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ccf5ca69e4d6aab16ab119e67db598a3eb4e5536dccde29de2c8e18e0d1b4610"
    end
  end

  def install
    bin.install "coxswain", "cox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coxswain --version")
  end
end
