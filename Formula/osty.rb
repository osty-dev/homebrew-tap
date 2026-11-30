class Osty < Formula
  desc "Pre-install supply-chain firewall, provenance and policy CLI for software fleets"
  homepage "https://osty.dev"
  version "0.1.0"
  license all_of: ["Apache-2.0", "LicenseRef-Osty-Source-Available"]

  on_macos do
    on_arm do
      url "https://github.com/osty-dev/osty/releases/download/v0.1.0/osty_0.1.0_darwin_arm64.tar.gz"
      sha256 "a12cb2882fba1e496f3ced0073273cf0f4a87755a4c03f360c029c074922d06c"
    end
    on_intel do
      url "https://github.com/osty-dev/osty/releases/download/v0.1.0/osty_0.1.0_darwin_amd64.tar.gz"
      sha256 "179054e0645f104e0258ae7e5b7b58a6692cd1c3a826a965dbab81c95eec0803"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/osty-dev/osty/releases/download/v0.1.0/osty_0.1.0_linux_arm64.tar.gz"
      sha256 "5d536abbd48567ec8b4910aae41fc1639aa2a7aa4abfeef6f3486147425c0b1d"
    end
    on_intel do
      url "https://github.com/osty-dev/osty/releases/download/v0.1.0/osty_0.1.0_linux_amd64.tar.gz"
      sha256 "49a8e656e199db3576331bcf8cbc2364bc8be9837babbceb9d611d6204a406dd"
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
