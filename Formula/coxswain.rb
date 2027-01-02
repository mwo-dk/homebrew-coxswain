class Coxswain < Formula
  desc "Norton Commander style file manager with Everything-speed search"
  homepage "https://github.com/mwo-dk/coxswain"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.4.0/coxswain-terminal-v3.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "800384beb0cf70f58d985fb1ed5ba733305d35494a816b6898bb6df1d19b306d"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.4.0/coxswain-terminal-v3.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "d4ddbc9e646e6ec33a060b5ced758cb3a1614a1a8e454bc5d59db3d50ab9c618"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.4.0/coxswain-terminal-v3.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "16e1b11e7e0903e89a56ef2724a93efebbc1835720ec8e0f1bfd99548cc016fa"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.4.0/coxswain-terminal-v3.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c99107bcbbe648d612280622f83ddb71c8bd5e86f04d655b78e9e801a3cfac53"
    end
  end

  def install
    bin.install "coxswain", "cox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coxswain --version")
  end
end
