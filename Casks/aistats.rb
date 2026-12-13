cask "aistats" do
  version "0.5.2"
  sha256 "995320e7b9f51755aa704bfd1c9cd771f7c4bd6c6f7389221a5590dd34cae6c6"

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
