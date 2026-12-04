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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.3/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "8743a9b96c3978c44b2afa2763fbbe7c1399cb5be1c79e999567e1191ea96ed6"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.3/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "786adef79dd729ac025e7f8b1655e4ed29fe227bd9bf2021ecb9b0c8c38372cd"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.3/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "13604818d3cbb49825c0a4cf82ef0572845384e938f77df17b902f0b30e3d600"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.3/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6aca37334cad5692268ac68aaf141d0c672479ce9d8753246c96ffef2468d79"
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
