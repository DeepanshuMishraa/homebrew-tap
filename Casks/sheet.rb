cask "sheet" do
  version "1.2.0"
  sha256 "3f0b5a64c906b74901f989aedc5c385cf48c58a84ffa5c7373a1c0d532d719db"

  url "https://github.com/DeepanshuMishraa/sheet/releases/download/v#{version}/Sheet-macos-arm64.dmg"
  name "Sheet"
  desc "Local-first design tool with an infinite canvas"
  homepage "https://sheet.dipxsy.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Sheet.app"

  caveats <<~EOS
    Sheet is not notarized by Apple. If macOS cannot verify Sheet and you
    trust the download, open System Settings > Privacy & Security after
    trying to launch Sheet and choose Open Anyway.
  EOS
end
