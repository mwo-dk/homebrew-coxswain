class Coxswain < Formula
  desc "Norton Commander style file manager with Everything-speed search"
  homepage "https://github.com/mwo-dk/coxswain"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v2.39.0/coxswain-terminal-v2.39.0-aarch64-apple-darwin.tar.gz"
      sha256 "8e48db1f44cab07e280e31608797f3b84fdd840b6120e4926f4b2f5af830c54b"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v2.39.0/coxswain-terminal-v2.39.0-x86_64-apple-darwin.tar.gz"
      sha256 "c34ccc8b9adb3dcaaa1a50af273752dd402a08dffdf5a2939bfa4c75121c0df0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v2.39.0/coxswain-terminal-v2.39.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "594dc59d3f9a06d4e15997791d658c6571bfef91498f980a69baab564b1ac2a1"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v2.39.0/coxswain-terminal-v2.39.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6659932c7a05e672d0bc2f9f272a3b8e032b15f79481ebcf61adb41e1baad307"
    end
  end

  def install
    bin.install "coxswain", "cox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coxswain --version")
  end
end
