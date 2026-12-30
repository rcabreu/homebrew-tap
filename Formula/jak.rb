class Jak < Formula
  desc "BitchX-style console IRC client in C++23"
  homepage "https://github.com/rcabreu/jak"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/rcabreu/jak/releases/download/v0.1.0/jak-0.1.0-macos-arm64.tar.gz"
      sha256 "2c6d3ae29bea41782cbb7a2cdb999e77553ddb6c6821bfc50f565c0eaea9c019"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rcabreu/jak/releases/download/v0.1.0/jak-0.1.0-linux-x86_64.tar.gz"
      sha256 "51be50d9c8a76b73050e2de946587bd2ec98aff5cc88103326877850b60893ea"
    end
    on_arm do
      url "https://github.com/rcabreu/jak/releases/download/v0.1.0/jak-0.1.0-linux-arm64.tar.gz"
      sha256 "ad515f3048ea990b2036df2ff5649b0dafc53281ca7d68c58fa45a47b0d39c66"
    end
  end

  def install
    bin.install "jak"
  end

  test do
    assert_match "jak", shell_output("#{bin}/jak --version")
  end
end
