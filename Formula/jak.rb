class Jak < Formula
  desc "BitchX-style console IRC client in C++23"
  homepage "https://github.com/rcabreu/jak"
  url "https://github.com/rcabreu/jak/releases/download/v0.1.0/jak-0.1.0-macos-arm64.tar.gz"
  sha256 "2c6d3ae29bea41782cbb7a2cdb999e77553ddb6c6821bfc50f565c0eaea9c019"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "jak"
  end

  test do
    assert_match "jak", shell_output("#{bin}/jak --version")
  end
end
