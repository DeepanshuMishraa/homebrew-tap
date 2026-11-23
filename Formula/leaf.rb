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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.1/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "15e60c93818056082c655b956699e7296667cb0c7e1d077a685d31118df2828f"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.1/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "5a83318bfce6d6c7e07ef3a8fcb0665626306fcecbd3a56d87d254d5f90b532b"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.1/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0b506679a32a07a844f160cd6d61c9972c8f90b5cf6ab650fa17fbda33be8e3"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.1/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66528523582f42e5e083d8edf91e839f28d949ab37972961719a645455625807"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
