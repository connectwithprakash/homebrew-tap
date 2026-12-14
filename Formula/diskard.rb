class Diskard < Formula
  desc "Developer-aware disk cleanup CLI"
  homepage "https://github.com/connectwithprakash/diskard"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/connectwithprakash/diskard/releases/download/v0.2.0/diskard-aarch64-apple-darwin.tar.gz"
      sha256 "b9e64905e8b90cce2a10499ee386cb10621e591ec65a01afe39a1af7b8acc12d"
    else
      url "https://github.com/connectwithprakash/diskard/releases/download/v0.2.0/diskard-x86_64-apple-darwin.tar.gz"
      sha256 "a86ce9e40c395039cf51e1a74fc315b9877b7361e9cc44cc6eb3d532f73c328d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/connectwithprakash/diskard/releases/download/v0.2.0/diskard-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a3524279c42d16f3e03e5919cc1a072bb7cba29eb3b85a8b2ad1c362ecefe26f"
    else
      url "https://github.com/connectwithprakash/diskard/releases/download/v0.2.0/diskard-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "682ad3afb6b984b3177177ebadc13ff2a0993cf9a8150b6f67d1de6417002285"
    end
  end

  def install
    bin.install "diskard"
  end

  test do
    assert_match "diskard", shell_output("#{bin}/diskard --version")
  end
end
