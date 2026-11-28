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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.2/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "2ed23f89c44a71db7b778a7e921db94881036aac8ad95c43fd6934115f7e4147"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.2/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "6bfc9609eb0bf7821df96e8ff39ae1c4880aed5f666e87e85336e36634658604"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.2/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e07d9f2590ce2961c1cdf9dfa0f121821c1d9a26446a2b46d723afc4994341d5"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.2/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f9b563765f09629d048572871e4143d30cd25c5553cf1b3aefea605de7a67ea6"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
