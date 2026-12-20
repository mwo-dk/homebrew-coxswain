class Coxswain < Formula
  desc "Norton Commander style file manager with Everything-speed search"
  homepage "https://github.com/mwo-dk/coxswain"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.0.0/coxswain-terminal-v3.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "bca38bbff7c025efd6aa8388f6f2216ca5941a38555d6f3a186eb05c2b2911ff"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.0.0/coxswain-terminal-v3.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "16a8af69aa6c6deeca7641a03efe87c3016a006840f801bd9ad9caeababf5450"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.0.0/coxswain-terminal-v3.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ec018d9c2628978b44f4eb7b293f48116ff3491a06b81f215e184199c3002fca"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v3.0.0/coxswain-terminal-v3.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5926a30c8b793e479740a10299db37f4a13b830fd04d1561aeccc2e611058275"
    end
  end

  def install
    bin.install "coxswain", "cox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coxswain --version")
  end
end
