cask "subcast" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.26"
  sha256 arm:   "9724c0fbd1c1c28ff24aa8aaa9162fb5466ada5dc7e1a2230300d3f220c1dfd9",
         intel: "8d5359d17cb3c889ab734d6598558736f5e865e91e418415698625496d4dc1dc"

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
