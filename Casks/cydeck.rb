cask "cydeck" do
  version "0.11.0"
  sha256 "c608729bede3ac0ea7e33482891bf6507b818c555bc2250191f18082458985ab"

  url "https://github.com/oozoofrog/cydeck/releases/download/v#{version}/Cydeck-#{version}-universal.dmg"
  name "Cydeck"
  desc "Hardware monitor and local MCP server for AI coding agents"
  homepage "https://oozoofrog.dev/cydeck/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Cydeck.app"
  binary "#{appdir}/Cydeck.app/Contents/MacOS/cydeck"

  zap trash: [
    "~/Library/Application Support/Cydeck",
    "~/Library/Preferences/com.oozoofrog.cydeck.plist",
  ]
end
