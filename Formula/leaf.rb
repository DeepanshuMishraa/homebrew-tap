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
      sha256 "46052a6f5e5430a941529ae88680402500b4379ce3d43cb4a22ff51281daeee3"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.1/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "6334cdf1c814930024c1b1096ed26dffa694d37cfd2bf1bcf4d25f4078611217"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.1/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "54f6119f790eab0cc4f2b196a563b9f9018921fe4e95db2513dedc11fa9b555e"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.1/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c3a62b38a555acc6ec57299a04784da5238e4460d037536ada6539c4288f59b"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
