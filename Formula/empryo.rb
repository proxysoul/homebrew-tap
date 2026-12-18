class Empryo < Formula
  desc "AI coding harness that edits symbols, not strings"
  homepage "https://empryo.com/"
  version "4.1.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.empryo.com/v#{version}/empryo-#{version}-darwin-arm64.tar.gz"
      sha256 "cf2f78909c0a0be1c3af32daa549f7be33fe2b22d3fd98515606d6a3d2ac220a"
    end
    on_intel do
      url "https://dl.empryo.com/v#{version}/empryo-#{version}-darwin-x64.tar.gz"
      sha256 "3a8e22ecac92277210766c71fcbefb235c22fb4877d84d80feb34eb0c7ce9e5a"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.empryo.com/v#{version}/empryo-#{version}-linux-arm64.tar.gz"
      sha256 "31891a968a5c71e8a59ab5b4c869efc10fe9a674c8837747bc109790dcce8cad"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://dl.empryo.com/v#{version}/empryo-#{version}-linux-x64.tar.gz"
        sha256 "d744df45a9854bd1eff923e67e2f15944c7bac436203590cce0851ab5c042eae"
      else
        url "https://dl.empryo.com/v#{version}/empryo-#{version}-linux-x64-baseline.tar.gz"
        sha256 "65ea04c21f18879b627d8cb8812f0f83f5e6ab6521a20871500edb07e0e5bd7b"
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
