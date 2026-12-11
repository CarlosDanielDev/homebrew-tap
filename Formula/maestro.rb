class Maestro < Formula
  desc "Turns GitHub issues into tested, gated PRs using local AI coding CLIs"
  homepage "https://github.com/CarlosDanielDev/maestro"
  license "MIT"
  version "0.34.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CarlosDanielDev/maestro/releases/download/v0.34.0/maestro-v0.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "aabfdb47bbb8e999821a0130c43c08099c9c5ed25d34020b91bd1c66fc924137"
    else
      url "https://github.com/CarlosDanielDev/maestro/releases/download/v0.34.0/maestro-v0.34.0-x86_64-apple-darwin.tar.gz"
      sha256 "b6a612b96c20e3b63a48971f9ccfbe3c2bf3601a4491c487ed2defd85dea6249"
    end
  end

  on_linux do
    url "https://github.com/CarlosDanielDev/maestro/releases/download/v0.34.0/maestro-v0.34.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "2ca32492a21e5e72410b0eb764a6f9c941c9328e5392b256fdc8ab906fb11815"
  end

  def install
    bin.install "maestro"
    man1.install "maestro.1"
    bash_completion.install "completions/maestro.bash" => "maestro"
    zsh_completion.install "completions/_maestro"
    fish_completion.install "completions/maestro.fish"
  end

  test do
    assert_match "maestro", shell_output("#{bin}/maestro --help")
  end
end
