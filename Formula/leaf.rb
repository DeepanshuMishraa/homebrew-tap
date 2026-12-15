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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.3/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "072414eca0154896058c6134dac9b8a719f7eda67bf0d22ddba8107df1b13016"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.3/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "2d22a7306ac1cb6f915b8eb40aaeb502f7a16f2593c0c79b67dc057c68cb0e3b"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.3/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b38f54bc62282bcd34e35a98d7399302129ef3b7b4a73b0471ec2c536b02bd9a"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.3/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e3e0720c56267464a1660e31676b3bb53001b5b5f90d111b81bef768a512c566"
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
