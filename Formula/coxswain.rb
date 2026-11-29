class Coxswain < Formula
  desc "Norton Commander style file manager with Everything-speed search"
  homepage "https://github.com/mwo-dk/coxswain"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v2.38.0/coxswain-terminal-v2.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "bcf7de31b3dee830f5a9771c4c75e7953c891e181711981f1158a8bffd6df910"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v2.38.0/coxswain-terminal-v2.38.0-x86_64-apple-darwin.tar.gz"
      sha256 "00377abd279974c0d3b18b732013f4c20925ce955b839706d2aa02633bc54b89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v2.38.0/coxswain-terminal-v2.38.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a76818aed8ef61dd03772914e66ca9fc878e49975677c03c844b1aa9015f1e6c"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v2.38.0/coxswain-terminal-v2.38.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cbc500cdd3ef427d55f8b5a179313a61bcf377c98047015e086ba64314d92e71"
    end
  end

  def install
    bin.install "coxswain", "cox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coxswain --version")
  end
end
