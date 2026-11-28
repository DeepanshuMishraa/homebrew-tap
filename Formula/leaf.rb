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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.1/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "aa5a2644649d56e76a0860685640aff3e4d8a4864e57891ab8d817cd270093df"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.1/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "a033ebde0d29fc9faf19da6f3fc1ad5b5eb911a18178a5bb3aa080fd1ecc7c14"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.1/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3215e82b7e839040577eb60bb2f1fdf1a909b765420fa498eef9b2e9b6e612bf"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.19.1/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ebb44e7e4f9fbbf279c9ea27c12353bb55e1eab6ca19880d48861079c12da700"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
