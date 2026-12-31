cask "qiaomu-kindle" do
  arch arm: "arm64", intel: "x86_64"

  version "1.17.4"
  sha256 arm:   "9bd165431dab985f6e102bb54cabb022553f5104e67456d8ddb7a54b5f7c6480",
         intel: "57e8ea51b91a6e1890dc8063094a0b1ec9dca728edad63ea9be4759984eb7056"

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
