cask "a2a-panel" do
  arch arm: "aarch64", intel: "x64"

  version "0.7.0"
  sha256 arm:   "ddd250fda521c2d4e83d1fc8ace55abbd3da9ef50d38a7054c10cbcc1276be6a",
         intel: "33bdd47342b2c31be6c4ab2ffaa1ea44499fed15b5580c8df6888c0555fd8de3"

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
