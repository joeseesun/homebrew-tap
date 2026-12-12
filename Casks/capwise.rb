cask "capwise" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.26"
  sha256 arm:   "2cbe2bddaabdc7778de46d86f20dd4be60243e539b6b4f43a7d34ec332cbb79b",
         intel: "fb8139e6d41bbfb0a2dee61108e616d65f32d1c4d1721f25cc3866de22652cc2"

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
