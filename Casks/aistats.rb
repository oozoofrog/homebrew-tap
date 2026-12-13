cask "aistats" do
  version "0.5.0"
  sha256 "285e3d28ad0d8ce2a7f27ac525fae0c8f51847e169d7f28aa4d1dc049150a05c"

  url "https://github.com/oozoofrog/aistats/releases/download/v#{version}/AIStats-#{version}-universal.dmg"
  name "AIStats"
  desc "macOS hardware HUD and local MCP server for AI coding agents"
  homepage "https://oozoofrog.github.io/aistats/"

  depends_on macos: ">= :sonoma"

  app "AIStats.app"
  binary "#{appdir}/AIStats.app/Contents/MacOS/aistats"

  zap trash: [
    "~/Library/Application Support/AIStats",
    "~/Library/Preferences/com.oozoofrog.aistats.plist",
  ]
end
