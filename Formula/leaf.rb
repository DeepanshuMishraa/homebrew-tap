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
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.0/leaf-aarch64-apple-darwin.tar.gz"
      sha256 "f8eb3c17ced05a9b3769b9ef6b5ac85ddfb38ac6350c1ee727faf457407e431a"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.0/leaf-x86_64-apple-darwin.tar.gz"
      sha256 "dc28a4d6453a898a030095497628de3df50a3fae73f8edaed5d9baf6c8d4956f"
    end
  end

  on_linux do
    depends_on "alsa-lib"

    on_arm do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.0/leaf-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "167a9ba8f607b75045aaf17ad0391d01794cc4fd2b1345c4a5669d5e8b693fc5"
    end
    on_intel do
      url "https://github.com/DeepanshuMishraa/leaf/releases/download/v0.18.0/leaf-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "046443ca776856875d59ae733a7a2ce9333f9a5a7c55710911474143492b41af"
    end
  end

  def install
    bin.install "leaf"
  end

  test do
    assert_equal "leaf #{version}", shell_output("#{bin}/leaf version").strip
  end
end
