class Banjo < Formula
  desc "Fast terminal Markdown reader with review comments and multiplexer integration"
  homepage "https://github.com/mini-pylon/banjo"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mini-pylon/banjo/releases/download/v0.3.0/banjo-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "8db453c2a05775b363c4563861d8c396ad165ab9a651ae15bfc4852559596d96"
    end

    on_intel do
      url "https://github.com/mini-pylon/banjo/releases/download/v0.3.0/banjo-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "d5ed3c6054b971aa016b4df572b3e3b1fd8ea899413abf7f4348648a0219a361"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mini-pylon/banjo/releases/download/v0.3.0/banjo-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a2316676c4812b5f8f7d6b74680b6edbd8853ff23210e7e4437d5ec3cbdc06a3"
    end

    on_intel do
      url "https://github.com/mini-pylon/banjo/releases/download/v0.3.0/banjo-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3840ac9f7ccc288ce60f01589575cbdbfda32ee2e6f0b64f0176be664cd17657"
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
