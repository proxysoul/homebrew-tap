class Empryo < Formula
  desc "AI coding harness that edits symbols, not strings"
  homepage "https://empryo.com/"
  version "4.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.empryo.com/v#{version}/empryo-#{version}-darwin-arm64.tar.gz"
      sha256 "d01600312e321de66b1f91bcdaf4c8cbda01547eed5ef22201c522ce29d6d2e7"
    end
    on_intel do
      url "https://dl.empryo.com/v#{version}/empryo-#{version}-darwin-x64.tar.gz"
      sha256 "97ae942f2be102542cb707b9b32008f0a8c935bf0069775592543825feea3ad9"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.empryo.com/v#{version}/empryo-#{version}-linux-arm64.tar.gz"
      sha256 "ced369fbb5cc7ca1f0104bfe12a5beec3fe9a8d545bf7b733c9ea137e8a7d50a"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://dl.empryo.com/v#{version}/empryo-#{version}-linux-x64.tar.gz"
        sha256 "f7eabb857424e7024ff4f5f4f23eed617858909c3a885117553593c25f4f6be9"
      else
        url "https://dl.empryo.com/v#{version}/empryo-#{version}-linux-x64-baseline.tar.gz"
        sha256 "440ce391742e141ed2d031e604ed0d1b6e7d95bf184e73321779c7629798c514"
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
