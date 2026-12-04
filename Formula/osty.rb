class Osty < Formula
  desc "Pre-install supply-chain firewall, provenance and policy CLI for software fleets"
  homepage "https://osty.dev"
  version "0.1.3"
  license all_of: ["Apache-2.0", "LicenseRef-Osty-Source-Available"]

  on_macos do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.3/osty_0.1.3_darwin_arm64.tar.gz"
      sha256 "e4d43ad839137742f7929b9a9f053141ec4baf5a45f647351f05669f9cf78b12"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.3/osty_0.1.3_darwin_amd64.tar.gz"
      sha256 "92ae278675869aa0914ffdce509033d95c677dcbe2bf38bcea7ece8bab488aa7"
    end
  end

  on_linux do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.3/osty_0.1.3_linux_arm64.tar.gz"
      sha256 "e9330932ca733177281732312f8e4d09f2ac48724fb2feb978a2a83776393069"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.3/osty_0.1.3_linux_amd64.tar.gz"
      sha256 "20eb6dae2125f81a8d0ef49c7cd745ec8b2bb14c8565a24841e52425a9c71699"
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
