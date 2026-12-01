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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.0/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "3d8e6195f39ed6474335222b414f852b5347bf853477a054d6835c2ad86e6315"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.0/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "32d17504a26964f5772503ef26bddca589368c09ea01d0831d4c3500c817bf90"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.0/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "70281155aca2b00cb1e04655259fd5d0b8278ac21b6bc571beddc473be0a4c31"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.0/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b91d991e480c352de1ac43393e017909fcf8f1e46dcd1673c2197fc62149f59a"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
