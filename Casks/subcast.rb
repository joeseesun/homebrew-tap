cask "subcast" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.30"
  sha256 arm:   "09d380e0b75868e032e250186d87cd71773b8f911f80409e97d00c78bb8414d5",
         intel: "d5f117d6e279eb889bd80628f730c04eeefd6fdf5e77dc712d6d7ac15c72dcfd"

  url "https://github.com/joeseesun/subcast/releases/download/v#{version}/SubCast_#{version}_#{arch}.dmg"
  name "SubCast"
  name "声渡"
  desc "Podcast and YouTube player with bilingual subtitles, deep reads, and AI Q&A"
  homepage "https://subcast.qiaomu.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "SubCast.app"

  zap trash: [
    "~/Library/Application Support/ai.qiaomu.subcast",
    "~/Library/Caches/ai.qiaomu.subcast",
    "~/Library/Preferences/ai.qiaomu.subcast.plist",
  ]
end
