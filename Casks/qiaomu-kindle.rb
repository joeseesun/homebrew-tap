cask "qiaomu-kindle" do
  arch arm: "arm64", intel: "x86_64"

  version "1.17.3"
  sha256 arm:   "ad260b2dfeedeb9e30b973c877f5c6a4f1d77e63bca00fa01c5eb6e393bf93bb",
         intel: "2bd9a9dfb3e5223e75acd78975fb213ae909a971e8e453dffd0aa636f5b4a687"

  url "https://github.com/joeseesun/kindle-push-macos/releases/download/v#{version}/KindlePush-#{version}-macos-#{arch}.dmg"
  name "Qiaomu Kindle Helper"
  name "乔木 Kindle 助手"
  desc "Bilingual ebook translator and Wi-Fi delivery tool for Kindle and KOReader"
  homepage "https://kindle.qiaomu.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "乔木 Kindle 助手.app"

  zap trash: [
    "~/Library/Application Support/KindlePush",
    "~/Library/Caches/KindlePush",
    "~/Library/Caches/local.chase.KindlePush",
    "~/Library/Preferences/local.chase.KindlePush.plist",
  ]
end
