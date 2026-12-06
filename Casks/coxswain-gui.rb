cask "coxswain-gui" do
  version "2.39.0"
  sha256 arm:          "85463f970b3d22886bbba24b30aba577fff9323b6f796d9584d916c089125079",
         intel:        "dcb513908cce57ec402554ae3e5322d6f65a6f7a0e2646c62c59ffcbb569aea3",
         x86_64_linux: "89a53dea732eee408479b56c6d561d0de27bcbd3afadc44ba0dae6c0c91c8464"

  on_macos do
    arch arm: "aarch64", intel: "x64"

    url "https://github.com/mwo-dk/coxswain/releases/download/v#{version}/Coxswain_#{version}_#{arch}.dmg"

    app "Coxswain.app"
  end
  on_linux do
    url "https://github.com/mwo-dk/coxswain/releases/download/v#{version}/Coxswain_#{version}_amd64.AppImage"

    depends_on arch: :x86_64

    binary "Coxswain_#{version}_amd64.AppImage", target: "coxswain-gui"
  end

  name "Coxswain"
  desc "Norton Commander style file manager with Everything-speed search (desktop app)"
  homepage "https://github.com/mwo-dk/coxswain"

  preflight_steps do
    on_linux do
      set_permissions "Coxswain_{{version}}_amd64.AppImage", "0755"
    end
  end

  # Not notarized: without the quarantine flag cleared, macOS says the app is damaged.
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Coxswain.app"]
    end
  end

  # The search helper runs from inside the bundle: stopped before an upgrade or uninstall
  # replaces it, or macOS kills it and reports a crash. A launchctl remove, not the uninstall
  # stanza's launchctl, which would delete the LaunchAgent and so turn off Start with my session; launchd loads it
  # again at login, and the next app start hands it back at once.
  uninstall_preflight_steps do
    on_macos do
      run "/bin/launchctl", args: ["remove", "dk.mwo.coxswain.index"], must_succeed: false
    end
  end

  # Config and state in the coxswain config folder stay: the terminal app shares them. The
  # LaunchAgent goes with --zap only.
  zap launchctl: "dk.mwo.coxswain.index",
      trash:     [
        "~/Library/Caches/coxswain",
        "~/Library/WebKit/dk.mwo.coxswain",
      ]
end
