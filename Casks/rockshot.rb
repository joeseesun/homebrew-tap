cask "rockshot" do
  version "2.9.17"
  sha256 "3f5528500956d6531290e0c10b20c01a0a38bf323a75714eff834fdc28522086"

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
