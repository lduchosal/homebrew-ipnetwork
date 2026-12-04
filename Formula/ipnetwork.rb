class Ipnetwork < Formula
  desc "Command-line utility for complex IPv4 and IPv6 network calculations"
  homepage "https://github.com/lduchosal/ipnetwork"
  license "BSD-2-Clause"
  version "5.0.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lduchosal/ipnetwork/releases/download/5.0.2/ipnetwork-osx-arm64.tar.gz"
      sha256 "87a4e853d1061c636df54aae43c84010a961c7e10e5ac89092bc44921704c13d"
    else
      url "https://github.com/lduchosal/ipnetwork/releases/download/5.0.2/ipnetwork-osx-x64.tar.gz"
      sha256 "95e69f2519b701c2623ae76954f69278d26991489d00294ec5962a1db60d3e8c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lduchosal/ipnetwork/releases/download/5.0.2/ipnetwork-linux-arm64.tar.gz"
      sha256 "8884a9472944293127d0c7a3413d2203b94944d17c988eb9e04de08c585243c8"
    else
      url "https://github.com/lduchosal/ipnetwork/releases/download/5.0.2/ipnetwork-linux-x64.tar.gz"
      sha256 "8b137352545f66c09fa3916adb8e00453aa55664ac3b5bdcab810dd551fe1248"
    end
  end

  def install
    bin.install "ipnetwork"
  end

  test do
    output = shell_output("#{bin}/ipnetwork 10.0.0.0/8")
    assert_match "IPNetwork   : 10.0.0.0/8", output
  end
end
