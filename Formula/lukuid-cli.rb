# SPDX-License-Identifier: Apache-2.0
class LukuidCli < Formula
  desc "Inspect and verify .luku forensic evidence packages"
  homepage "https://github.com/lukuid/cli"
  license "Apache-2.0"
  head "https://github.com/lukuid/cli.git", branch: "main"

  depends_on "rust" => :build

  resource "lukuid-sdk" do
    url "https://github.com/lukuid/sdk.git", using: :git, branch: "main"
  end

  def install
    resource("lukuid-sdk").stage buildpath/"sdk"

    inreplace "Cargo.toml",
      /lukuid-sdk = \{ git = ".*", rev = ".*", version = ".*", default-features = false \}/,
      'lukuid-sdk = { path = "sdk/src/rust/lukuid-sdk", default-features = false }'

    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match "lukuid-cli", shell_output("#{bin}/lukuid-cli --help")
  end
end
