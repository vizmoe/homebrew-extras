cask "azahar" do
  arch arm: "arm64", intel: "x86_64"

  version "2127.1"
  sha256 arm:   "b4aa67f86ac69985d56f6e7e7d3b7e0c9e1e79411c761ace7f313a26aa839848",
         intel: "db6e35f104baac97037010abd31ca3671b6d54601502c0bc83724de7b8b64255"

  url "https://github.com/azahar-emu/azahar/releases/download/#{version}/azahar-macos-#{arch}-#{version}.zip"
  name "Azahar"
  desc "Nintendo 3DS emulator"
  homepage "https://github.com/azahar-emu/azahar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "azahar-macos-#{arch}-#{version}/Azahar.app", target: "Azahar.app"

  uninstall quit: "org.azahar-emu.azahar"

  zap trash: [
    "~/Library/Application Support/Azahar",
    "~/Library/Preferences/org.azahar-emu.azahar.plist",
    "~/Library/Saved Application State/org.azahar-emu.azahar.savedState",
  ]

  caveats <<~EOS
    Azahar is signed ad-hoc and is not accepted by Gatekeeper.
  EOS
end
