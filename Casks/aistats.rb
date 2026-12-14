cask "aistats" do
  version "0.5.3"
  sha256 "17a3781354424cb98329f79070f0549a2ac5a38765be7d70aae62e5ad249bdfa"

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
