class Fcrit < Formula
  desc "Fork of crit with Go LSP code intelligence in diffs"
  homepage "https://github.com/sho-hata/crit"
  version "0.1.9"
  # Bumped after v1.1.6 was published by mistake, so 0.x reads as newer.
  version_scheme 1
  license "MIT"

  # Installs the same `crit` binary as homebrew-core's upstream formula.
  conflicts_with "crit", because: "both install a `crit` binary"

  on_macos do
    on_arm do
      url "https://github.com/sho-hata/crit/releases/download/v0.1.9/crit-darwin-arm64"
      sha256 "9e7c422b6dc64f18fc3083ab637623709bba4a25acb8249c63fe3244263c641d"
    end
    on_intel do
      url "https://github.com/sho-hata/crit/releases/download/v0.1.9/crit-darwin-amd64"
      sha256 "d083f12cc1485773645d1f1f690deb298ad4081f3f3d590d03b43f69815198f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sho-hata/crit/releases/download/v0.1.9/crit-linux-arm64"
      sha256 "dfefc16ef0a1d5b7cafe6ecb7119d4ea2c30606895d16f404e690214ab1c65e3"
    end
    on_intel do
      url "https://github.com/sho-hata/crit/releases/download/v0.1.9/crit-linux-amd64"
      sha256 "68e64639056c5e911e868108bb0c3e5c7b5c8390618b230d681db66e970707ff"
    end
  end

  def install
    binary = Dir["crit-*"].first || "crit"
    bin.install binary => "crit"
  end

  test do
    output = shell_output("#{bin}/crit --version").strip
    assert_match "0.1.9", output
    # Guards against the upstream homebrew-core binary being picked up.
    assert_match "sho-hata/crit", output
  end
end
