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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.5/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "e15b570f17c460197496844cdcc32d069d11ef7717bb23ab5a6379857b851bd3"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.5/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "c788404701838fec2e83114c247c3ca4a353fb6e55b547f3a5f9d9bf1286f0df"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.5/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63f07f5f1567673b2e442f92805eef1a45ec1a5ae30b305fc52cf62db81ac38c"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.5/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab237c6b20556e4f2c2260a9cd3759ee8284ceedce8e487b5f6a0bdfe6c51b73"
    end
  end

  def install
    bin.install "leaf"
    prefix.install "LICENSE.assimp"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
