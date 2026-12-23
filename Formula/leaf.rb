class Leaf < Formula
  desc "Read PDFs, markdown files and web articles in the terminal, and review diffs"
  homepage "https://leaf.dipxsy.app"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.2/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "74e75997e13183a609d0100b531bba0dc821938ab092acccc6aa70250b851296"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.2/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "0153e7b20f68a93084e6816259bc7c853c8b29bcee067f9b7ed856ebf1c5a8df"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.2/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ff9ca3985bfc3a1de881c29a326f2fa3adc9ea76878d0064da1f1deb00fe167"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.2/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6ff383600738c81a0ec61c6308112eb2783f07c3a6fc0185f5d62c610c5692a"
    end
  end

  def install
    bin.install "leaf"
    prefix.install "LICENSE.assimp"
  end

  def caveats
    "Run leaf browser setup to try Terminal Browser."
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
