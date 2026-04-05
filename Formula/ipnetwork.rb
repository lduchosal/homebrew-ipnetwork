class Ipnetwork < Formula
  desc "Command-line utility for complex IPv4 and IPv6 network calculations"
  homepage "https://github.com/lduchosal/ipnetwork"
  license "BSD-2-Clause"
  version "4.2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lduchosal/ipnetwork/releases/download/4.2.0/ipnetwork-osx-arm64.tar.gz"
      sha256 "dc91b398a17827af213f9ea8fe77c94f10271f5422da75f52a8c0ef1020abb70"
    else
      url "https://github.com/lduchosal/ipnetwork/releases/download/4.2.0/ipnetwork-osx-x64.tar.gz"
      sha256 "e71e2a1e55c3574c4bf1633de14d4e82a6601274dc2b5918ed34eb61e5e0203f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lduchosal/ipnetwork/releases/download/4.2.0/ipnetwork-linux-arm64.tar.gz"
      sha256 "5197c1862a40eb5fbaf843bd4dcfc6bf11712e6cdd8f7c88d55719fc4014e581"
    else
      url "https://github.com/lduchosal/ipnetwork/releases/download/4.2.0/ipnetwork-linux-x64.tar.gz"
      sha256 "027eef6ca9b70e3a91f5850f090992ccd6aef9fc1189d3de00bfce2c535b7521"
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
