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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.2/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "13b048fdea6efdf34db1a9c31841544d32f90e36ffa0622525c696c9bb4ff538"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.2/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "2527ae4ca8a876367f7524a666ba7d5ef331d3e38a35f40d4b8ee2f87c144bee"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.2/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a21abb56c8f8228def52e081a3d2d541e3014d695f657d15c32aa5d62f5b5d73"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.2/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d1a133c61a4bb69b4837db5ed22e2c717c4cdac8ed687b4ee16f538cefb57a7"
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
