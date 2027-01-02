# [INPUT]: Sip 正式版双架构公证 DMG。
# [OUTPUT]: 安装 Sip.app。
# [POS]: 由 sync_casks.py 同步版本和 SHA-256。
# [PROTOCOL]: Update this header on change, then check AGENTS.md
cask "sip" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.19"
  sha256 arm:   "e3b86b82c59469069ac3657923350b765bf9bca2909f136481454c8eef42ea04",
         intel: "66914f10eb019788be4b15bcfce391985d46884523eb6d8a6d836a708d021546"

  url "https://github.com/joeseesun/sip/releases/download/v#{version}/Sip-#{version}-macos-#{arch}.dmg"
  name "Sip"
  desc "RSS, podcast and ebook reader with local web clipping"
  homepage "https://sip.qiaomu.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Sip.app"

  zap trash: [
    "~/Library/Caches/ai.qiaomu.sip",
    "~/Library/Preferences/ai.qiaomu.sip.plist",
  ]
end
