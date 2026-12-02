class Maestro < Formula
  desc "Multi-session Claude Code orchestrator with Matrix-style TUI"
  homepage "https://github.com/CarlosDanielDev/maestro"
  license "MIT"
  version "0.34.0-nightly.20261202"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CarlosDanielDev/maestro/releases/download/v0.34.0-nightly.20261202/maestro-v0.34.0-nightly.20261202-aarch64-apple-darwin.tar.gz"
      sha256 "9707f8aaa4daad59292dcf1788c0edca24ae3af7ebffb04db6ea59eb6f68a04b"
    else
      url "https://github.com/CarlosDanielDev/maestro/releases/download/v0.34.0-nightly.20261202/maestro-v0.34.0-nightly.20261202-x86_64-apple-darwin.tar.gz"
      sha256 "20656c8ee733054d50bc5f2d6ac5d57e779151157a8ac94fcb30af33f8655c41"
    end
  end

  on_linux do
    url "https://github.com/CarlosDanielDev/maestro/releases/download/v0.34.0-nightly.20261202/maestro-v0.34.0-nightly.20261202-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "ae93803c54ae54294582dab721ef04b18a244611ec87d600886bf227561aa021"
  end

  def install
    bin.install "maestro"
  end

  test do
    assert_match "maestro", shell_output("#{bin}/maestro --help")
  end
end
