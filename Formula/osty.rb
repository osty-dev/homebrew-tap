class Osty < Formula
  desc "Pre-install supply-chain firewall, provenance and policy CLI for software fleets"
  homepage "https://osty.dev"
  version "0.1.8"
  license all_of: ["Apache-2.0", "LicenseRef-Osty-Source-Available"]

  on_macos do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.8/osty_0.1.8_darwin_arm64.tar.gz"
      sha256 "516bb95e8d99fcaca201bbd3d56c19aa72b85ef668659fd3eb360176f12cd41b"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.8/osty_0.1.8_darwin_amd64.tar.gz"
      sha256 "781f12bb009bb17a459977d7d71b9554fa42ccd6d6f7cd25725c81a747ed9f9a"
    end
  end

  on_linux do
    on_arm do
      url "https://osty.dev/dl/cli/homebrew/v0.1.8/osty_0.1.8_linux_arm64.tar.gz"
      sha256 "3f4426b9b3952a613c42b841e4097c62399700d2fc7e008c605d15878c5b8676"
    end
    on_intel do
      url "https://osty.dev/dl/cli/homebrew/v0.1.8/osty_0.1.8_linux_amd64.tar.gz"
      sha256 "b38838d6a76a95da6f5daed7c31980862d7a457c4f809308873d970b11c5a0ae"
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
