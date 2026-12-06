cask "a2a-panel-beta" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.0-rc.1"
  sha256 arm:   "ac5b9391cdd8db411eb941937e00e466a149a3605951cdef143a050c232c115a",
         intel: "ae16c0f6c92e2e1445e05dbba9c9e99627f18bd2e9fdb45a5725f4150f801cd6"

  url "https://github.com/CHANDARA-code/a2a-panel/releases/download/v#{version}/A2A.Panel_#{version}_#{arch}.dmg",
      verified: "github.com/CHANDARA-code/a2a-panel/"
  name "A2A Panel"
  desc "Lightweight Rust/Tauri desktop app for multi-agent orchestration with Claude Code, Antigravity, Codex, Free Claude Code, and 9Router"
  homepage "https://github.com/CHANDARA-code/a2a-panel"

  depends_on macos: ">= :big_sur"
  depends_on formula: "node"

  app "A2A Panel.app"
  binary "#{appdir}/A2A Panel.app/Contents/Resources/backend/cli.js", target: "a2a-panel"

  postflight do
    set_permissions "#{appdir}/A2A Panel.app/Contents/Resources/backend/cli.js", "+x"
  end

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
