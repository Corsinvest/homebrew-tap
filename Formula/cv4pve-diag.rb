class Cv4pveDiag < Formula
  desc "Diagnostic tool for Proxmox VE: checks nodes, VMs, LXC containers and storage for common issues"
  homepage "https://github.com/Corsinvest/cv4pve-diag"
  version "2.9.0"
  license "GPL-3.0"

  on_macos do
    on_intel do
      url "https://github.com/Corsinvest/cv4pve-diag/releases/download/v2.9.0/cv4pve-diag-osx-x64.zip"
      sha256 "e58ef353e914dffa273fe1dd6d430e4813635e622832965e8f859c8e52bbc8a1"
    end
    on_arm do
      url "https://github.com/Corsinvest/cv4pve-diag/releases/download/v2.9.0/cv4pve-diag-osx-arm64.zip"
      sha256 "2e53af273e41a9e64ff1c14358ae01c87e149e4b46707d7ad9bb9d7ca81cfd4c"
    end
  end

  def install
    bin.install "cv4pve-diag"
  end

  test do
    assert_match "cv4pve-diag", shell_output("#{bin}/cv4pve-diag --version")
  end
end
