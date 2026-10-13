class Fcrit < Formula
  desc "Fork of crit with Go LSP code intelligence in diffs"
  homepage "https://github.com/sho-hata/crit"
  version "0.1.8"
  # Bumped after v1.1.6 was published by mistake, so 0.x reads as newer.
  version_scheme 1
  license "MIT"

  # Installs the same `crit` binary as homebrew-core's upstream formula.
  conflicts_with "crit", because: "both install a `crit` binary"

  on_macos do
    on_arm do
      url "https://github.com/sho-hata/crit/releases/download/v0.1.8/crit-darwin-arm64"
      sha256 "93983f0b058e3f88ef426cbcea484f96ffd06635c35fb957dc8529aa2296ccbe"
    end
    on_intel do
      url "https://github.com/sho-hata/crit/releases/download/v0.1.8/crit-darwin-amd64"
      sha256 "a7b1352f2bc806521b2cba3705b3c29cfeefa9fed2b11faa40f90d982a610285"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sho-hata/crit/releases/download/v0.1.8/crit-linux-arm64"
      sha256 "0f31bbce967539a336ae6b265a40520051f030d298e821af5fc349eb339b3320"
    end
    on_intel do
      url "https://github.com/sho-hata/crit/releases/download/v0.1.8/crit-linux-amd64"
      sha256 "80ee04f2d32f684d13d2741e9187d45f6be3244c6f5c228b01bd54057d57236d"
    end
  end

  def install
    binary = Dir["crit-*"].first || "crit"
    bin.install binary => "crit"
  end

  test do
    output = shell_output("#{bin}/crit --version").strip
    assert_match "0.1.8", output
    # Guards against the upstream homebrew-core binary being picked up.
    assert_match "sho-hata/crit", output
  end
end
