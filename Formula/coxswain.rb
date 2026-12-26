class Coxswain < Formula
  desc "Norton Commander style file manager with Everything-speed search"
  homepage "https://github.com/mwo-dk/coxswain"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.1.0/coxswain-terminal-v3.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "79ec04fdbf3485f95a63190bf74c7cb92dbbae2244770361708b38e3b387b420"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.1.0/coxswain-terminal-v3.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "b9f6279d33d77c1243ffd4441364d91d5795c0cd2f737ca45cd91a31bf8aa75f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.1.0/coxswain-terminal-v3.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e5136a9dea3d83fd353afc399d0c438860295286001482bd77a0e6a2d5b75b92"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.1.0/coxswain-terminal-v3.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "efa651793b0aee4354cc1e13cc2fb3f7d43a96c433853b3a411645075c142a8b"
    end
  end

  def install
    bin.install "coxswain", "cox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coxswain --version")
  end
end
