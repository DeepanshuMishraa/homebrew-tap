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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.1/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "b865313e7d93f792388a87358fd9b091db7435fe7aff76915fba609e30e90564"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.1/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "72efc78f2f6cef332cdca0ba0d42486d67a96c179869bf68774805f025d3afc3"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.1/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5cb79a48cc3fa4655605f465d4f1c7544ebbfe40506a509118382f00b2976b36"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.21.1/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04f9342325497a0dca1f713df9d74e1211b11490a498fc909b710101ed051f56"
    end
  end

  def install
    bin.install "leaf"
    prefix.install "LICENSE.assimp"
  end

  def caveats
    "Run leaf browser setup to try Terminal Browser."
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
