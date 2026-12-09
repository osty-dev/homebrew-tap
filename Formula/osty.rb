class Osty < Formula
  desc "Pre-install supply-chain firewall, provenance and policy CLI for software fleets"
  homepage "https://osty.dev"
  version "0.1.7"
  license all_of: ["Apache-2.0", "LicenseRef-Osty-Source-Available"]

  on_macos do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.7/osty_0.1.7_darwin_arm64.tar.gz"
      sha256 "3eecd6b416213d9475ca26129a4eb887b0f04f82bf0a4a13e82b580b64211b9c"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.7/osty_0.1.7_darwin_amd64.tar.gz"
      sha256 "89cbb4eca4a463d3d5e65c991231cdc547a6bed8b2f5824cac90c5b8f8e217ab"
    end
  end

  on_linux do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.7/osty_0.1.7_linux_arm64.tar.gz"
      sha256 "b011113c332dd0f5fa0b9224aad3fe5f979eb4c356c252f5adacf0e3247d57dd"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.7/osty_0.1.7_linux_amd64.tar.gz"
      sha256 "e78250cc39c9dd078d0507d68a8141b5c6f6c93232e2ecc2ec674f267d501791"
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
