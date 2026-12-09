class Osty < Formula
  desc "Pre-install supply-chain firewall, provenance and policy CLI for software fleets"
  homepage "https://osty.dev"
  version "0.1.6"
  license all_of: ["Apache-2.0", "LicenseRef-Osty-Source-Available"]

  on_macos do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.6/osty_0.1.6_darwin_arm64.tar.gz"
      sha256 "f114d1cdbe21b962f4536234e220b9a0a21fe84c254457efe0014ca70e4ed8c1"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.6/osty_0.1.6_darwin_amd64.tar.gz"
      sha256 "6b9daca26c1c65120e46d580939160a61310e92f54f6fa0c62c81131d8763a10"
    end
  end

  on_linux do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.6/osty_0.1.6_linux_arm64.tar.gz"
      sha256 "e1cd45f4f806c2bb2f9e31dcb3a1a0f22fd9c9c934c0c8b80cbee0463fe58514"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.6/osty_0.1.6_linux_amd64.tar.gz"
      sha256 "239c44f4ead2b9a75e948059b6305d83cda211c08c6bc63e643661948e08c051"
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
