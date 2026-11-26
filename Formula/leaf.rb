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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.4/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "8b589e2666bae3bb05798f3a6b54fd98207d459d479e672645a6e757ea9748f7"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.4/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "25d9ba86183eedce60cae76f2ed6516c4bf923a0580ec00ab382024a2e5875e8"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.4/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "266243c67029d622cbb39f6814876fa3b28951bd957894c808266cc352ac713c"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.4/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f168769d195e9000ffc751312507f374e3c0af70d5f1bb3a46b4f330ef25e9a"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
