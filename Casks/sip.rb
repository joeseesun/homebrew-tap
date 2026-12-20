# [INPUT]: Sip 正式版双架构公证 DMG。
# [OUTPUT]: 安装 Sip.app。
# [POS]: 由 sync_casks.py 同步版本和 SHA-256。
# [PROTOCOL]: Update this header on change, then check AGENTS.md
cask "sip" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.4"
  sha256 arm:   "d823d09263e50bff5a383e24b59406dede68e441c32ea484f71d25e75667c89f",
         intel: "b71e68b312e6eb2cf3000b806da51fd5ace3a4303b065f9a18f53bd7797e7063"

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
