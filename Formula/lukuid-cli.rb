# SPDX-License-Identifier: Apache-2.0
class LukuidCli < Formula
  desc "Inspect and verify .luku forensic evidence packages"
  homepage "https://github.com/lukuid/cli"
  license "Apache-2.0"
  version "1.0.11"

  on_macos do
    url "https://github.com/lukuid/cli/releases/download/v1.0.11/lukuid-cli-1.0.11-aarch64-apple-darwin.tar.gz"
    sha256 "a5a175569c4f3651d0cf203ab9bce6e73ce6bd21d031ca78d29336be754990a7"
  end

  def install
    bin.install "lukuid-cli"
  end

  test do
    assert_match "lukuid-cli", shell_output("#{bin}/lukuid-cli --help")
  end
end
