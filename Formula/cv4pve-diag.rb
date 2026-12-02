class Cv4pveDiag < Formula
  desc "Diagnostic tool for Proxmox VE: checks nodes, VMs, LXC containers and storage for common issues"
  homepage "https://github.com/Corsinvest/cv4pve-diag"
  version "2.10.0"
  license "GPL-3.0"

  on_macos do
    on_intel do
      url "https://github.com/Corsinvest/cv4pve-diag/releases/download/v2.10.0/cv4pve-diag-osx-x64.zip"
      sha256 "373c2f1fd74eee673b53a895c04c614087fa77c4c58aedf8d1fb0a480155f012"
    end
    on_arm do
      url "https://github.com/Corsinvest/cv4pve-diag/releases/download/v2.10.0/cv4pve-diag-osx-arm64.zip"
      sha256 "adf8c7fa8a7e902c01363bcba908ce663b6402603797b344a7ddff76b37caea8"
    end
  end

  def install
    bin.install "cv4pve-diag"
  end

  test do
    assert_match "cv4pve-diag", shell_output("#{bin}/cv4pve-diag --version")
  end
end
