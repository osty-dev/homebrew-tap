class Osty < Formula
  desc "Pre-install supply-chain firewall, provenance and policy CLI for software fleets"
  homepage "https://osty.dev"
  version "0.1.9"
  license all_of: ["Apache-2.0", "LicenseRef-Osty-Source-Available"]

  on_macos do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.9/osty_0.1.9_darwin_arm64.tar.gz"
      sha256 "c58b499707467fe309641ed725db98c1132e836b483ccf30d3bdf743b0dc711d"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.9/osty_0.1.9_darwin_amd64.tar.gz"
      sha256 "bb9ab596bd6da7a6a48e9496b9046654d75c90da073999f196c5ff7656f50d75"
    end
  end

  on_linux do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.9/osty_0.1.9_linux_arm64.tar.gz"
      sha256 "72807f35370a0f3b836ec0a65e87d4bb1efe1961962f00eafaf41e95816c443e"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.9/osty_0.1.9_linux_amd64.tar.gz"
      sha256 "da2276f36aa990eb5cc21f4c493d71d2e0539c80a43279f485e9f64bed91b8fe"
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
