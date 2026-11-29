cask "ligrol" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.13"
  sha256 arm:   "789419dd4de059e004f1510078e409ed70a6e02af87def4d25586ff08583ce95",
         intel: "c0c67f7e4e81388650bb8994296e943f1f3a9dda20c51a1fd2d5eb1c80d263f2"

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
