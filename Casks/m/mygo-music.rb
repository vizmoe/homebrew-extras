cask "mygo-music" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.27"
  sha256 arm:   "82a5569d9d018e1825cc00d59951609e3043e045699f8eb1a4cd4521bc8c016b",
         intel: "750577746ffa806ccf3d87c7433e694b8077d6a6d97cd43e9a42140ba1ab327e"

  url "https://github.com/egoist/mygo-music/releases/download/v#{version}/mygo-music-#{version}-#{arch}.dmg"
  name "MyGo Music"
  desc "Native music player extensible with plugins"
  homepage "https://music.egoist.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "MyGo Music.app"

  uninstall quit: "dev.egoist.music"

  zap trash: [
    "~/Library/Application Support/MyGo Music",
    "~/Library/Caches/dev.egoist.music",
    "~/Library/Caches/MyGo Music",
    "~/Library/HTTPStorages/dev.egoist.music",
    "~/Library/Logs/MyGo Music",
    "~/Library/Preferences/dev.egoist.music.plist",
    "~/Library/Saved Application State/dev.egoist.music.savedState",
    "~/Library/WebKit/dev.egoist.music",
  ]
end
