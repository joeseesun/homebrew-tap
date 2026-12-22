# [INPUT]: Sip 正式版双架构公证 DMG。
# [OUTPUT]: 安装 Sip.app。
# [POS]: 由 sync_casks.py 同步版本和 SHA-256。
# [PROTOCOL]: Update this header on change, then check AGENTS.md
cask "sip" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:   "e207f2fc15e582b925666a6e1e613d30256d56e9f8e6c554f08ddcf9f1e9f686",
         intel: "5e6a0292b76d90853df28ad8be3a9e1457dfecdb0de68089a7b3da923d89dc95"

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
