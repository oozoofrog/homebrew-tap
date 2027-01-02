cask "cydeck" do
  version "1.26.0"
  sha256 "eb405e3fe12a07235343c81d34cb40fad70a0177c985fd99369e4423097ccaee"

  url "https://github.com/oozoofrog/cydeck/releases/download/v#{version}/Cydeck-#{version}-universal.dmg"
  name "Cydeck"
  desc "Hardware monitor and local MCP server for AI coding agents"
  homepage "https://oozoofrog.dev/cydeck/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Cydeck.app"
  binary "#{appdir}/Cydeck.app/Contents/MacOS/cydeck"

  preflight_steps do
    terminate_process "CydeckMenu"
    terminate_process "AIStatsMenu"
    remove "AIStats.app", base: :appdir, recursive: true
    remove "Cydeck.app", base: :appdir, recursive: true
    remove "/opt/homebrew/bin/aistats", symlink_target_contains: "AIStats.app"
    remove "/usr/local/bin/aistats", symlink_target_contains: "AIStats.app"
  end

  uninstall quit: "com.oozoofrog.cydeck"

  zap trash: [
    "~/Library/Application Support/Cydeck",
    "~/Library/Preferences/com.oozoofrog.cydeck.plist",
  ]

  caveats <<~EOS
    Launch Cydeck:
      open -a Cydeck

    Register the local MCP server with your AI coding agent:
      cydeck install claude-code   # or codex, antigravity, claude-desktop, cursor, all
  EOS
end
