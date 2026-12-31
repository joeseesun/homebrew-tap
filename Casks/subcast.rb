cask "subcast" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.31"
  sha256 arm:   "7b248ab1c8f0aba1d03e5f07dcacf1db60286bfb15da0a470e5bde36846bfc1c",
         intel: "98bd453dae6a1707a4a2124d534620299ec11cfa07053f5168eee52f59b9af31"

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
