cask "capwise" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.25"
  sha256 arm:   "b6036e06155b162a7dd633449e49761c6ba6899fb92282812cb791a9280252ec",
         intel: "5e45d2e723c256f1dc1556f26f472e3b388ea6f9bbdc4a2c8558544c179ad106"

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
