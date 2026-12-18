class Empryo < Formula
  desc "AI coding harness that edits symbols, not strings"
  homepage "https://empryo.com/"
  version "4.1.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.empryo.com/v#{version}/empryo-#{version}-darwin-arm64.tar.gz"
      sha256 "a25a0b16b809404d6e89e7d45e31fe797ae8390504a8ed2f3786e5b71827db7b"
    end
    on_intel do
      url "https://dl.empryo.com/v#{version}/empryo-#{version}-darwin-x64.tar.gz"
      sha256 "107dc66cecd28d6749db3c5106720ea6e138f0e850d3e2517f1b981b9efbf6f9"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.empryo.com/v#{version}/empryo-#{version}-linux-arm64.tar.gz"
      sha256 "0f1f83df865e3b353431f232af26a819c70cba1779712aa4bd6965494de1f6e1"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://dl.empryo.com/v#{version}/empryo-#{version}-linux-x64.tar.gz"
        sha256 "7e8ed44026636648400d1980c943bb0ea28ea1d82d8c5308d46e952e04e7acd6"
      else
        url "https://dl.empryo.com/v#{version}/empryo-#{version}-linux-x64-baseline.tar.gz"
        sha256 "029b79529adbf196f51e47afca42e873d8b39467bb0ef0334e0b0ae52e3bf4a0"
      end
    end
  end

  def install
    libexec.install Dir["*"]
    (bin/"empryo").write <<~SH
      #!/bin/bash
      set -euo pipefail
      runtime="${HOME}/.empryo/bin/empryo"
      if [ ! -x "${runtime}" ] || [ "#{libexec}/empryo" -nt "${runtime}" ]; then
        bash "#{libexec}/install.sh" --quiet
      fi
      exec "${runtime}" "$@"
    SH
    bin.install_symlink bin/"empryo" => "em"
  end

  def caveats
    <<~EOS
      Empryo sets up its runtime in ~/.empryo the first time you run it.
      Start it with: empryo
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{libexec}/empryo --version")
  end
end
