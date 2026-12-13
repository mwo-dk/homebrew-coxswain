class Coxswain < Formula
  desc "Norton Commander style file manager with Everything-speed search"
  homepage "https://github.com/mwo-dk/coxswain"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v2.40.0/coxswain-terminal-v2.40.0-aarch64-apple-darwin.tar.gz"
      sha256 "7113e6eee0886f5fd0fa3f9648c0a44edf1d78fae5c324531ef3a4238184ea20"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v2.40.0/coxswain-terminal-v2.40.0-x86_64-apple-darwin.tar.gz"
      sha256 "d45769b9a3f8f5b2794d14dac69cc3e90a03e7cd1b5e078fe9d74d5ccf4617fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mwo-dk/coxswain/releases/download/v2.40.0/coxswain-terminal-v2.40.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ef22c0eed59b99f3b8e0c4b0b586329d755141c0226ed58dd9c68e37755b72be"
    end
    on_intel do
      url "https://github.com/mwo-dk/coxswain/releases/download/v2.40.0/coxswain-terminal-v2.40.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "460393ecef466c5e09e528cb49e885b6cdc764fef348b9f361b19e30bddb2105"
    end
  end

  def install
    bin.install "coxswain", "cox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coxswain --version")
  end
end
