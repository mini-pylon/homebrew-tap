class Banjo < Formula
  desc "Fast, extensible TUI Markdown reader with native Rex integration"
  homepage "https://github.com/mini-pylon/banjo"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mini-pylon/banjo/releases/download/v0.1.0/banjo-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "98b66065f0098c7e1f304c851752605dfb37deca288d9eb51a06b53acc169398"
    end

    on_intel do
      url "https://github.com/mini-pylon/banjo/releases/download/v0.1.0/banjo-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "5394fa9b899da21647115d6b568b451222674ae591b97d70f7dc44a0ad8d37e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mini-pylon/banjo/releases/download/v0.1.0/banjo-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4dd581fd91b7a35d35b67672e2a01781805eaf71794a48b115c2527becc8d4e2"
    end

    on_intel do
      url "https://github.com/mini-pylon/banjo/releases/download/v0.1.0/banjo-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3219d02e873fdc5108e825420e82195b90bbab0dfd26a975f4295bde433955d5"
    end
  end

  def install
    bin.install "banjo"
    bin.install "banjo-studio"
  end

  test do
    assert_match "banjo #{version}", shell_output("#{bin}/banjo --version")
  end
end
