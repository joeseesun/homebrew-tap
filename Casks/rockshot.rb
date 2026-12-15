cask "rockshot" do
  version "2.9.14"
  sha256 "c1029728df3a850a6e443ba5a0bbd26f9be4c6624a0ffd08cc8a0122aab54114"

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
