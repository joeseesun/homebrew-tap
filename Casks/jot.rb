cask "jot" do
  version "1.6.0"
  sha256 "7fca7bf53bca36d91f2cfcf59e49802a7939567e469d4f239b9aaa1fc099a859"

  url "https://github.com/joeseesun/qiaomu-jot/releases/download/v#{version}/Jot-#{version}.dmg"
  name "Jot"
  name "乔木闪记"
  desc "Quick-capture thoughts, selections, screenshots, and files into Markdown"
  homepage "https://jot.qiaomu.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Jot.app"

  zap trash: [
    "~/Library/Application Support/Jot",
    "~/Library/Caches/ai.qiaomu.ob-helper",
    "~/Library/Preferences/Jot.plist",
  ]
end
