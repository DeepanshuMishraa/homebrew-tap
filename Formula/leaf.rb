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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.3/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "6c69a55a8524677647a5515a5c0b63bae9a1d1209a3e73e98944de9bbdd77718"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.3/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "5b16d73e52437807563dbfd91710f7dd6ebd4bc3288dfd6348e3c6f17285d34b"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.3/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "64474514f0ab6495fa4eb77cbda444933b288e86ccd705f7caee0c81d1497d09"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.3/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b9279c8fe0cb51be55328e4352d37b27eb38d16dab919b47bdc08acb410dae7"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
