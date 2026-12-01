class Osty < Formula
  desc "Pre-install supply-chain firewall, provenance and policy CLI for software fleets"
  homepage "https://osty.dev"
  version "0.1.1"
  license all_of: ["Apache-2.0", "LicenseRef-Osty-Source-Available"]

  on_macos do
    on_arm do
      url "https://github.com/osty-dev/osty/releases/download/v0.1.1/osty_0.1.1_darwin_arm64.tar.gz"
      sha256 "2f96b8f6e350c1adf346c4029040799d9293965ab9b5521b48e9b75b6894b1c0"
    end
    on_intel do
      url "https://github.com/osty-dev/osty/releases/download/v0.1.1/osty_0.1.1_darwin_amd64.tar.gz"
      sha256 "edfb01d727f928732c7fe8eebad2c8d9db0ec5a57629de5e620d3f8054a52e0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/osty-dev/osty/releases/download/v0.1.1/osty_0.1.1_linux_arm64.tar.gz"
      sha256 "acf1011aa92eb8127b426f4234e45d1c031df00f247b2ec5ce30fb6cb6bec14b"
    end
    on_intel do
      url "https://github.com/osty-dev/osty/releases/download/v0.1.1/osty_0.1.1_linux_amd64.tar.gz"
      sha256 "d502e19e204e4e0c336ead050649ff1f2a61660bb82dc9927347e81ff2e7befb"
    end
  end

  def install
    bin.install "osty"
    prefix.install "LICENSE", "NOTICE", "licenses"
  end

  test do
    assert_match "osty #{version}", shell_output("#{bin}/osty version")
  end
end
