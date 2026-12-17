class Banjo < Formula
  desc "Fast, extensible TUI Markdown reader with native Rex integration"
  homepage "https://github.com/mini-pylon/banjo"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mini-pylon/banjo/releases/download/v0.2.0/banjo-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "972306d1340e377588860bfb1ab948dfa0cffef4c0bac5e5171f898debe76fc8"
    end

    on_intel do
      url "https://github.com/mini-pylon/banjo/releases/download/v0.2.0/banjo-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "1ac5380c0919d79c757c7b98cdaba289ccde4b706ce91df4aeb71abd91dfcb52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mini-pylon/banjo/releases/download/v0.2.0/banjo-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c8582137ebad8d41d36e8a9be2fbf9cd640268a15b9ee2639ac7b0634584035"
    end

    on_intel do
      url "https://github.com/mini-pylon/banjo/releases/download/v0.2.0/banjo-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86240753d3cc1fdc583e22ec770c9611e83e470909a0fb73c867fa174ac6abad"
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
