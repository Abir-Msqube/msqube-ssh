cask "termix" do
  version "2.0.0"
  sha256 "2e381ac504093bfa72d16ee20043640724394729b2ca0e6b26c9eac19aeb6d08"

  url "https://github.com/Msqube-SSH/Msqube/releases/download/release-#{version}-tag/termix_macos_universal_dmg.dmg"
  name "Msqube"
  desc "Web-based server management platform with SSH terminal, tunneling, and file editing"
  homepage "https://github.com/Msqube-SSH/Msqube"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Msqube.app"

  zap trash: [
    "~/Library/Application Support/termix",
    "~/Library/Caches/com.karmaa.termix",
    "~/Library/Caches/com.karmaa.termix.ShipIt",
    "~/Library/Preferences/com.karmaa.termix.plist",
    "~/Library/Saved Application State/com.karmaa.termix.savedState",
  ]
end
