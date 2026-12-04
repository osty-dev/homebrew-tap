class Osty < Formula
  desc "Pre-install supply-chain firewall, provenance and policy CLI for software fleets"
  homepage "https://osty.dev"
  version "0.1.4"
  license all_of: ["Apache-2.0", "LicenseRef-Osty-Source-Available"]

  on_macos do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.4/osty_0.1.4_darwin_arm64.tar.gz"
      sha256 "4f9049c94ab003e5cbd545f9b3b08a7a1dda5df092b84f35f538315d9dddd047"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.4/osty_0.1.4_darwin_amd64.tar.gz"
      sha256 "7e9ac24edc84c872e92178d66bd648cfb695d15301081f142f6ca9057e65efb3"
    end
  end

  on_linux do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.4/osty_0.1.4_linux_arm64.tar.gz"
      sha256 "321a8038c0853fd2b2a3616fa5943f36dfa48399f781d474958ad5d4a20b1daa"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.4/osty_0.1.4_linux_amd64.tar.gz"
      sha256 "72d3cfe735d6c9f7b785da3f26bfcc3a5f96e80800b7e0a8ede281e2e084fd4c"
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
