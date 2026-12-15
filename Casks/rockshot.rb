cask "rockshot" do
  version "2.9.16"
  sha256 "d37a0dbcb18d6e1fcddd583531a8b910dbfc67c904f7f973a019d6e934310683"

  url "https://github.com/joeseesun/rockshot/releases/download/v#{version}/Rockshot-v#{version}.dmg"
  name "Rockshot"
  desc "Screenshot, annotation, screen recording, and clipboard history studio"
  homepage "https://rockshot.qiaomu.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Rockshot.app"
  binary "#{appdir}/Rockshot.app/Contents/Helpers/rockshot"

  zap trash: [
    "~/Library/Application Support/Rockshot",
    "~/Library/Caches/ai.qiaomu.rockshot",
    "~/Library/Preferences/ai.qiaomu.rockshot.plist",
  ]
end
