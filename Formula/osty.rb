class Osty < Formula
  desc "Pre-install supply-chain firewall, provenance and policy CLI for software fleets"
  homepage "https://osty.dev"
  version "0.1.2"
  license all_of: ["Apache-2.0", "LicenseRef-Osty-Source-Available"]

  on_macos do
    on_arm do
      url "https://github.com/osty-dev/osty/releases/download/v0.1.2/osty_0.1.2_darwin_arm64.tar.gz"
      sha256 "3cf0c16dd1d2d53a390ee36b637a70992e65f0f5bfeb2dcfb7cc476e78d90e64"
    end
    on_intel do
      url "https://github.com/osty-dev/osty/releases/download/v0.1.2/osty_0.1.2_darwin_amd64.tar.gz"
      sha256 "dfec3b41e84e8b8700ea8ff2a0ffe2f1eaef8e163e57838c054a36697f975764"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/osty-dev/osty/releases/download/v0.1.2/osty_0.1.2_linux_arm64.tar.gz"
      sha256 "b7c3d9a5e06573d02b8612f03ae02dd5221a060c3ebba9b2aff73594548e62b0"
    end
    on_intel do
      url "https://github.com/osty-dev/osty/releases/download/v0.1.2/osty_0.1.2_linux_amd64.tar.gz"
      sha256 "1f4627632cf113e76d69fca885c96e742ed2f13f874661c1d4c287416b1976da"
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
