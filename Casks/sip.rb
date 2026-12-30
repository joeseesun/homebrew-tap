# [INPUT]: Sip 正式版双架构公证 DMG。
# [OUTPUT]: 安装 Sip.app。
# [POS]: 由 sync_casks.py 同步版本和 SHA-256。
# [PROTOCOL]: Update this header on change, then check AGENTS.md
cask "sip" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.12"
  sha256 arm:   "21ef6231d0588782b95eabd74b7fcf285aa7240f0b5b16ac029879a3d0ab3c81",
         intel: "95097501db5b875c9316fee97a99c0d4c72fca873420ea8fe296d72f7a311544"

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
