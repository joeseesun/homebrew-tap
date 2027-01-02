cask "capwise" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.32"
  sha256 arm:   "579ff316f168b54a2f44743b1ca07cba088e2d30c938afdf83c7b2583ece894c",
         intel: "39e791ed9a77e8440717688cc9113c39b815476932d2ce20a75405e0b0f9c0a7"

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
