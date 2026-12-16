cask "subcast" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.28"
  sha256 arm:   "9656317d50b264973ca6054768ed44e7731cd08237a8185e54f58f47e3b62798",
         intel: "a456f36a51e12958633b12818462607f8e0b3dff2de7e105f0c9e82f0d082cef"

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
