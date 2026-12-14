class Diskard < Formula
  desc "Developer-aware disk cleanup CLI"
  homepage "https://github.com/connectwithprakash/diskard"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/connectwithprakash/diskard/releases/download/v0.3.0/diskard-aarch64-apple-darwin.tar.gz"
      sha256 "d849067d7a39eccb507e411626b03caed816bf43a89fc494ed8eafa02c0dbc6a"
    else
      url "https://github.com/connectwithprakash/diskard/releases/download/v0.3.0/diskard-x86_64-apple-darwin.tar.gz"
      sha256 "16627da319e2fa5b4479fb481473ca2401c5bd7118f0bcf73147c6c4d6b39cab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/connectwithprakash/diskard/releases/download/v0.3.0/diskard-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d70189013d21f0766feb2a7439dc4b10f2b14b83ac0eae48f09da08e08632595"
    else
      url "https://github.com/connectwithprakash/diskard/releases/download/v0.3.0/diskard-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d426f773cc79aaf38f6f23ee23007719b8a97882b911dfbe5b0b60a0c69472e5"
    end
  end

  def install
    bin.install "diskard"
  end

  test do
    assert_match "diskard", shell_output("#{bin}/diskard --version")
  end
end
