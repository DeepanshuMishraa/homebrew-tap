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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.3/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "a8daf6e679de1a514e4cb81ef51112ab0097cc2d93231ab21eb51260f7eb729c"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.3/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "a05aa877a2fdf0637ad0c03f01c7de36d04b439a8df2db6df4d2d6da2ac5d436"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.3/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c8dac04cf7ef4eff05234dc9074498c91f87595a452e2200dff4dbbed0ff82ac"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.22.3/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0ce5574f67fa1d4aa0fc7c4f86281a2472bc6c17ad0a36dffc0223776996155"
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
