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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.1/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "e1278a47c92bb559cd6ff9bb4bf7e9883a6824c70cc0ee3891f5036fdb5b78a3"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.1/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "07ea3588aa456bf63334cd2d4866cd62340d6a4329417810d80ce2245da55ba3"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.1/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57ebfac6acad7606eb56402c6c3093b1739e0f4546120c33c98e7608fa646cf5"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.1/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "69e6e6527e87e80471b8b1bffdfc7e0d689b66e2e775793e46be5e64c908dbcd"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
