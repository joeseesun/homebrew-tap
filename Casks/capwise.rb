cask "capwise" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.30"
  sha256 arm:   "f2a29617e7378c8236a79122bbb9b9c33103cf1a457fec00e0d44e712f084f40",
         intel: "51a952fe6f54bc3afa29a79daee5a5198ee28f25dc68b7d9dfc4c9a17f46b177"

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
