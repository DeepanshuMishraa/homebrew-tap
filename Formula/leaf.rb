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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.4/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "84d2c98213c4bd7093f2488045c6629022b1fbe6c9e37c8122c2f3b7fd2bc8c4"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.4/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "dfe018672cedf965e509a3badc0d0540477ac910f268066f1a43d93c3d45bf6f"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.4/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "09c9e1c401d8b88e472b319f652bcef2f670e35cdb99b2fecdf90d2ce583cf85"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.4/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5075e75aa66fcb2725e1a8049e4035b41811e8735fc14cc8844e043d29dcca14"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
