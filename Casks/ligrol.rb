cask "ligrol" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.12"
  sha256 arm:   "de39a835defce2687c5bd7dfb889391379dba9e9d9b4401ce0b47036b51a2452",
         intel: "58018eae30c24ca68e89d862158d33f09fd41e7e5cbc4fa5350cabbb25a96cc3"

  url "https://github.com/MegaBlackLabel/ligrol-app/releases/download/v#{version}/ligrol-#{version}-#{arch}-macos.dmg"
  name "Ligrol"
  desc "Desktop bookshelf and reader for purchased doujinshi"
  homepage "https://ligrol.app/"

  livecheck do
    url "https://github.com/MegaBlackLabel/ligrol-app/releases/latest"
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Ligrol.app"

  uninstall quit: "com.megablacklabel.ligrol"

  zap trash: [
    "~/Library/Application Support/ligrol",
    "~/Library/Caches/com.megablacklabel.ligrol",
    "~/Library/Logs/ligrol",
    "~/Library/Preferences/com.megablacklabel.ligrol.plist",
    "~/Library/Saved Application State/com.megablacklabel.ligrol.savedState",
  ]
end
