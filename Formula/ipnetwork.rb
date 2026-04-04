class Ipnetwork < Formula
  desc "Command-line utility for complex IPv4 and IPv6 network calculations"
  homepage "https://github.com/lduchosal/ipnetwork"
  license "BSD-2-Clause"
  version "4.1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lduchosal/ipnetwork/releases/download/4.1.1/ipnetwork-osx-arm64.tar.gz"
      sha256 "24fa5fc8fdadba5e3a7beacba1a0316e0501f7c094f02b4ecd22648cabda3d00"
    else
      url "https://github.com/lduchosal/ipnetwork/releases/download/4.1.1/ipnetwork-osx-x64.tar.gz"
      sha256 "3107fdde7a79c8270de60dfcacc420fa71eaa64c8611f7e95cf9a1efa96b3f80"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lduchosal/ipnetwork/releases/download/4.1.1/ipnetwork-linux-arm64.tar.gz"
      sha256 "7a878a163885cfc0d46b73a528a05420e5bbd69f841f22eb9371a78443b3a1bd"
    else
      url "https://github.com/lduchosal/ipnetwork/releases/download/4.1.1/ipnetwork-linux-x64.tar.gz"
      sha256 "793c2211a3f2f815cba32bac3497f961d9f349b407b379ef234e69b39a10df6c"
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
