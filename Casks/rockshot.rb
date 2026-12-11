cask "rockshot" do
  version "2.9.7"
  sha256 "bc6922af510e37b55a54864f5e9bfe27d13ca050c323f563067826b9ff6ec7ed"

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
