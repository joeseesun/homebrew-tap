# [INPUT]: Sip 正式版双架构公证 DMG。
# [OUTPUT]: 安装 Sip.app。
# [POS]: 由 sync_casks.py 同步版本和 SHA-256。
# [PROTOCOL]: Update this header on change, then check AGENTS.md
cask "sip" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.7"
  sha256 arm:   "da5becbd66c424d4acad82326716ff9faae89863cc6c19eb8384490b16a9d19b",
         intel: "10bc957e1dc5a4e388c56c4cbb8b3ec31705738997c3a48e3b1e1f3fc429fcbd"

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
