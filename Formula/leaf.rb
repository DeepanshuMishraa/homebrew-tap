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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.0/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "5e73bc2ed4dc6993c05edcabb6c6d223ebd054be098b106ba4edb10c5d87f729"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.0/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "97205de3d899f7dd5f0a77d0d7ce08a141a4d8d54dcf811025d978b251b88aab"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.0/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5e6e56663378b24965eb735c3d3e346d1a9b7e4458add15d6abb5400d4b134f"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.0/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d151138652f0c53175b16baa338d50c6dbd80c7b509ec1d4af0b9a96d0b7d14"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
