cask "subcast" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.27"
  sha256 arm:   "efc70907adf7e1d64468b22dbf3deb4611079fef03b0b9793d4e4664492bbd0e",
         intel: "a0cb2dc40e1f7ad8880be901cc03e7af4183f624d65c93e93b7efa703769675a"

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
