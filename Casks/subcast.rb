cask "subcast" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.29"
  sha256 arm:   "ab80aa5876f316b883e70829e8ab2724a90879468a393a90495213d61ccc62f8",
         intel: "de981b18009bd64588367338eb4ee80d1115e49175d5b2d88384f89b6f152831"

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
