class Osty < Formula
  desc "Pre-install supply-chain firewall, provenance and policy CLI for software fleets"
  homepage "https://osty.dev"
  version "0.1.10"
  license all_of: ["Apache-2.0", "LicenseRef-Osty-Source-Available"]

  on_macos do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.10/osty_0.1.10_darwin_arm64.tar.gz"
      sha256 "d6c070b5b90bb4c57ce666daae4807e434d1347d6ed850e83def2c9a3e324c80"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.10/osty_0.1.10_darwin_amd64.tar.gz"
      sha256 "474f9e038b486b4353303ccdcdeecfad1224d6c1ffd4f4e6f78da6054e3bbc29"
    end
  end

  on_linux do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.10/osty_0.1.10_linux_arm64.tar.gz"
      sha256 "668597e90bab5ce052862d1ee909e3d460dd3443ab167729e4da7b8d21426daa"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.10/osty_0.1.10_linux_amd64.tar.gz"
      sha256 "daebb9543747693e7e1812459572c11ce0378de0f5c3fa273638f1fdb73df9a7"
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
