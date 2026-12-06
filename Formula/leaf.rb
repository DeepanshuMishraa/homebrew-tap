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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.4/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "57f20d1c00f427f7e202a5fe51a796f7d42a99e8eb5eb92c9dd25a0051443184"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.4/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "165d4bc5761adb27eedc80391a0623c15818ba5e5f5729cdaf7e8780faa06a2a"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.4/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "94fc5f628400b94b27e337d5950e459fd3c742b8a30aef2fd14181db2943ef64"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.4/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f58704439504795c6374b3647e964ef7d7ad924225185a40bf055e2b5e05b21d"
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
