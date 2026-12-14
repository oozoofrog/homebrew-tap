cask "aistats" do
  version "0.8.0"
  sha256 "4902c1a7f1fe2ea716a9337192cda31fef75f8b95944894863619b37a33e01b3"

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
