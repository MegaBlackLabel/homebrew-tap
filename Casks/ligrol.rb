cask "ligrol" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.11"
  sha256 arm:   "81ac2aba3d3b53813276f4c0f7d82e7751418cd84eb98521fe3d9ed35f2fc293",
         intel: "f0bead81b482af164a086092f88d3700711fa8613982625253f50763fb5ffa5a"

  url "https://github.com/MegaBlackLabel/ligrol-app/releases/download/v#{version}/ligrol-#{version}-#{arch}-macos.dmg",
      verified: "github.com/MegaBlackLabel/ligrol-app/"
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
