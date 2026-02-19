class Diskard < Formula
  desc "Developer-aware disk cleanup CLI"
  homepage "https://github.com/connectwithprakash/diskard"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/connectwithprakash/diskard/releases/download/v0.1.1/diskard-aarch64-apple-darwin.tar.gz"
      sha256 "f0811f5d966786fabf40e1e9efd5d26c50793a4d47ac11f9f75a9ae2f6422cae"
    else
      url "https://github.com/connectwithprakash/diskard/releases/download/v0.1.1/diskard-x86_64-apple-darwin.tar.gz"
      sha256 "dfdbfcbea0a617c21ae020465645821e535e67eee96bd09eaa273a40cd007a5e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/connectwithprakash/diskard/releases/download/v0.1.1/diskard-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4901e158546a0b4695d1bbec11cd22bd5864c5ee04bee469c6f8a3c6b59b2c43"
    else
      url "https://github.com/connectwithprakash/diskard/releases/download/v0.1.1/diskard-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "433157c0d298abe2da4b4d1295f2e83d1d1bd93e1a68c6630b3e2aaa96d62baf"
    end
  end

  def install
    bin.install "diskard"
  end

  test do
    assert_match "diskard", shell_output("#{bin}/diskard --version")
  end
end
