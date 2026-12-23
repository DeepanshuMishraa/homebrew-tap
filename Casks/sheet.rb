cask "sheet" do
  version "1.0.3"
  sha256 "0ebe2970177c401ae4272f4bcb264a8c54881596e33e4aa683b47223b06d5bce"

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
