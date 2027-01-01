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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.4/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "c0d275da6947ba1bacf250fa71b8edfd1510d02d8f4bbb6eaabb733e1246316a"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.4/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "fde535772141d1fe768a889ceaffbed6df66ba9bb1f16c549bdc5efaeb8f8ce1"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.4/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b03d6d85fe41ede3732acbc49903ae0758f55414f5950134e0bc5bf87907e110"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.4/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd2166e135421c6292e785adcebacd7bffceeaf80047b34c621a99be4e2b90c6"
    end
  end

  def install
    bin.install "leaf"
    prefix.install "LICENSE.assimp"
    fish_completion.install "completions/leaf.fish"
    zsh_completion.install "completions/_leaf"
  end

  def caveats
    "Run leaf browser setup to try Terminal Browser."
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
