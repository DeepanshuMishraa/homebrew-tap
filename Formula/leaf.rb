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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.2/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "8852e6ef2a172f4290203b6c402bc670dab80b6596f44d9758de23e674cef940"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.2/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "4fb11849313fd82a0661612ed91abfd3204818a0a5da6986584c93bbc952c6a6"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.2/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "212c5ca3225751bc0dec2ff12388f63a8059716d2013c97bf439ba28d5fc3e17"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.20.2/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd14f12cb081c67979fa31665c5ef301c284f37fcad2381ef1715d5c368db1dd"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
