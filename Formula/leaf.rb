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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.3/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "4cbbe7c12a3355f82422bdd6a1f40254a8fb16330bd24f219f3b3d4a08e23e4b"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.3/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "b19cac89bfa0d98b1a73c8a106506f203c2d66b4559d68353fc54e7fb072c8e7"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.3/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0272b8f3eb3ab590ff944316c141a172f4928221671d43eacce71a9362bfce5"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.3/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b9d15275ba2c665d2d7be98b18aa57de318291bdd1e16872b1ae3a14bd807be4"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
