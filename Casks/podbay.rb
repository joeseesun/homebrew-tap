cask "podbay" do
  version "0.4.0"
  sha256 "df632fa513e57e0691db949619832569a38b9d037ca40416082079741cc80842"

  url "https://github.com/joeseesun/podbay/releases/download/v#{version}/Podbay-mac-apple-silicon.dmg"
  name "Podbay"
  name "泊声"
  desc "Native podcast studio for recording, transcription, and text-based editing"
  homepage "https://podbay.qiaomu.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "泊声.app"
  binary "#{appdir}/泊声.app/Contents/Helpers/podbay"

  zap trash: [
    "~/Library/Application Support/ai.qiaomu.podcast",
    "~/Library/Caches/ai.qiaomu.podcast",
    "~/Library/Preferences/podbay.plist",
  ]
end
