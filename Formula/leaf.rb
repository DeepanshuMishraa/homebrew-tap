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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.1/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "38cd1bbdad3546065e7a36e971a9bfb3c17c98ec8bc546afed83591b58eea2cf"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.1/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "44f3dc1adeca8e97e2a9684f8182d3e93b5f2d6eafada8600fef7f6ddaef46ac"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.1/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aefb9a0296b52f9dbcb4b5f82ad816336f141f3e38c57aedbee104bf10d5a0cd"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.1/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce85ecb950ddd87146f5bd965f02347bc2b6fbe955ef59044d0b36481c668df8"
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
