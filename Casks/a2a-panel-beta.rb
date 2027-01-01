cask "a2a-panel-beta" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.0-rc.5"
  sha256 arm:   "185e185ed2203904242180d4bd05d2e26e22dc5609f6545a2462f7e25383676f",
         intel: "03caace675b0850e9ef45525b0c4d0fe9cdcfa6c4331ce9980a9488fe2301494"

  url "https://github.com/CHANDARA-code/a2a-panel/releases/download/v#{version}/A2A.Panel_#{version}_#{arch}.dmg"
  name "A2A Panel"
  desc "Lightweight Rust/Tauri desktop app for multi-agent orchestration with Claude Code, Antigravity, Codex, Free Claude Code, and 9Router"
  homepage "https://github.com/CHANDARA-code/a2a-panel"

  depends_on macos: :big_sur
  depends_on formula: "node"

  app "A2A Panel.app"
  binary "#{appdir}/A2A Panel.app/Contents/Resources/backend/cli.js", target: "a2a-panel"

  zap trash: [
    "~/.a2a-panel",
    "~/Library/Application Support/io.github.chandara-code.a2a-panel",
    "~/Library/Caches/io.github.chandara-code.a2a-panel",
    "~/Library/Preferences/io.github.chandara-code.a2a-panel.plist",
  ]

  caveats <<~EOS
    If macOS Gatekeeper warns about an unsigned app, run once:
      xattr -dr com.apple.quarantine "#{appdir}/A2A Panel.app"

    Verify your local CLI setup anytime with:
      a2a-panel doctor
  EOS
end
