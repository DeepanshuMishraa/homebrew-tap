cask "sheet" do
  version "1.0.5"
  sha256 "cd602733fc640409d11aeefc63175e9097604adb0fcafb2461b694501c6758c5"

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
    run "/usr/bin/xattr", args: ["-drs", "com.apple.quarantine", "{{appdir}}/Sheet.app"],
                          writable_paths: ["Sheet.app"], writable_base: :appdir
  end

  caveats <<~EOS
    Sheet is not notarized by Apple. This cask verifies the DMG checksum and
    app signature, then removes the quarantine flag from Sheet.app only.
  EOS
end
