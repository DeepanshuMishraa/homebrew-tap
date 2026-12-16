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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.0/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "0c3219feb369268569bd42889a34c5af58351516242294196f6e288a94491cb8"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.0/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "34c5abef38c4833f40c74173d58e209c28c19552df69f79708755924162ea0b9"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.0/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8529d6bba9b9c1f484117c4fda00ffa865a02034cc8a8c2291b4a4f6e4415b99"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.0/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8533cfc4a32d9fcacc8719cdd869f365956e49d212781c1c051a013f92a5bc50"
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
