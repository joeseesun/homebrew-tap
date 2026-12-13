cask "rockshot" do
  version "2.9.10"
  sha256 "df26bbfb374f4ba1b8e646ee7968691e29e251434ab5879db54681b3cd9426d3"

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
