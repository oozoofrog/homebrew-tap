cask "aistats" do
  version "0.6.0"
  sha256 "858ed0b68f7b8b9e552ab71dea2fbf4a6bfe90c4c2e727787bc03c7493de4aed"

  url "https://github.com/oozoofrog/aistats/releases/download/v#{version}/AIStats-#{version}-universal.dmg"
  name "AIStats"
  desc "Pure-Swift macOS hardware monitor and local MCP server for AI coding agents"
  homepage "https://oozoofrog.dev/aistats/"

  depends_on macos: :sonoma

  app "AIStats.app"
  binary "#{appdir}/AIStats.app/Contents/MacOS/aistats"

  zap trash: [
    "~/Library/Preferences/com.oozoofrog.aistats.plist",
    "~/.aistats",
  ]
end
