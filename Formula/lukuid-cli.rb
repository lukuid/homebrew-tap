# SPDX-License-Identifier: Apache-2.0
class LukuidCli < Formula
  desc "Inspect and verify .luku forensic evidence packages"
  homepage "https://github.com/lukuid/cli"
  license "Apache-2.0"
  version "1.0.13"

  on_macos do
    url "https://github.com/lukuid/cli/releases/download/v1.0.13/lukuid-cli-1.0.13-aarch64-apple-darwin.tar.gz"
    sha256 "5769ab455f541601b2e2c6a82877517fba4fc4a970ad65e34504e98dbe7fb0f0"
  end

  def install
    bin.install "lukuid-cli"
  end

  test do
    assert_match "lukuid-cli", shell_output("#{bin}/lukuid-cli --help")
  end
end
