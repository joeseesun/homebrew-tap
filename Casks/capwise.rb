cask "capwise" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.31"
  sha256 arm:   "21393d4499bba1ce1833752801b70151574a3241b3227d1bd532125439829a1e",
         intel: "2dcabb26aa3483cbf181ea9e3f7b4b1c6954763fe07641e0bb335d84b4ca5b6e"

  url "https://github.com/joeseesun/capwise/releases/download/v#{version}/Capwise_#{version}_#{arch}.app.tar.gz"
  name "Capwise"
  name "灵录"
  desc "Native screen recording, bilingual captions, and AI editing studio"
  homepage "https://capwise.qiaomu.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Capwise.app"

  zap trash: [
    "~/Library/Application Support/com.capwise.app",
    "~/Library/Caches/com.capwise.app",
    "~/Library/Preferences/com.capwise.app.plist",
  ]
end
