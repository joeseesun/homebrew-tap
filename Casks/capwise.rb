cask "capwise" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.28"
  sha256 arm:   "71570750890cc71fd5b23d6d2a95918eb9eb854f5a40db010441149c0c07a494",
         intel: "41cb528362021c5e45f0bdad5655c1795d5e554130674d39d728d2ceba1e3bfe"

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
