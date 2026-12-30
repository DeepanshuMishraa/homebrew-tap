cask "sheet" do
  version "1.8.0"
  sha256 "e703d413bd0fb2fc850efab7d9cacfa01e5b09dd86d3ca6c349b1fdd827a0701"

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
  depends_on macos: :ventura

  app "Sheet.app"

  postflight_steps do
    run "/usr/bin/codesign", args: ["--verify", "--deep", "--strict", "{{appdir}}/Sheet.app"]
  end
end
