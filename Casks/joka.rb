cask "joka" do
  arch arm: "arm64", intel: "amd64"

  version "0.8.2"
  sha256 arm:   "2c081c2d79d454f003443e5d66f76a9290415e3d030c110e5bed43510b46355d",
         intel: "55ef0876f83a9fd4b560b5f4ee82e0bc521ce94732e9ba9ad22b8d6715fd1d13"

  url "https://github.com/joeseesun/joka/releases/download/v#{version}/Joka-#{version}-#{arch}.dmg"
  name "Joka"
  desc "Turn selected text into publication-grade posters with one shortcut"
  homepage "https://joka.qiaomu.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Joka.app"

  zap trash: [
    "~/Library/Application Support/Joka",
    "~/Library/Caches/ai.qiaomu.joka",
    "~/Library/Caches/Joka",
    "~/Library/Preferences/ai.qiaomu.joka.plist",
  ]
end
