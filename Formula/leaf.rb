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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.2/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "fe806d6272c1e0c2f6099de47e217fb1eaf4db4415ce9fd93f2a24bb550bcca4"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.2/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "9e1284c5a254b4764025e8f07da0a1d9dca1559907d0351710091834b0ec7337"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.2/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa670623b0cf11251483490d6304c4a0868638b6d09054ed4e20ec9b0955f879"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.2/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f84e48f8391ab8165ed581c7db3127852fa2ae4eb55ebc477869cce760b3533"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
