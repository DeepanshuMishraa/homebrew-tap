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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.0/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "d9580b55db561c4f83960c3a7d201b568dfa0a466902aa23b7197a8c47530518"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.0/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "f99e5b7badf42ac45bd6c42599daf4ea56160048869457d55a39980627f80ec0"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.0/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a83b36f2c23ae23adf406063919f99aa24aa5244c3e87571302e1dbabc60957d"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.0/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ac58d95171353be565f00297f1d812738138be27b1712b0358ec6c369de2848"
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
