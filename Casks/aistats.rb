cask "aistats" do
  version "0.10.0"
  sha256 "8270d387452269f9de2b4bfa9354123da575b42cd6b930c354f243d65d921f2e"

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
