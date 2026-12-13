cask "capwise" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.27"
  sha256 arm:   "2c812b654675534bc5c6442d9f1ef7cc13f4be95875194b4e41f15b3ad0d0bf7",
         intel: "185e7b935a393c16c777c610f1be2edd830349be6ad2bbf6a6f4578e6f055c42"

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
