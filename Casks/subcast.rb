cask "subcast" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.25"
  sha256 arm:   "4dcb65820b68a48c2b8994711aa46fcaa8773082a63e0fbb1e7794b40d5691cf",
         intel: "682f897f8addc89707f545062dbba6d8421e758207e14383c7523e0c31e927c9"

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
  depends_on macos: :big_sur

  app "SubCast.app"

  zap trash: [
    "~/Library/Application Support/ai.qiaomu.subcast",
    "~/Library/Caches/ai.qiaomu.subcast",
    "~/Library/Preferences/ai.qiaomu.subcast.plist",
  ]
end
