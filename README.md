# LukuID Homebrew Tap

This directory is the source for the standalone Homebrew tap repository that should be published as `lukuid/homebrew-tap`.

Homebrew expects:

- the GitHub repository name to start with `homebrew-`
- formulae to live under `Formula/`

Once published as its own repository, users will be able to install the CLI with:

```bash
brew install lukuid/tap/lukuid-cli
```

## Current state

The tap currently ships a bootstrap `lukuid-cli` formula that builds from source from the `main` branches of:

- `https://github.com/lukuid/cli`
- `https://github.com/lukuid/sdk`

This is intentional while the repositories and prebuilt release archives are still being finalized. It keeps the tap structurally valid today and gives the CLI release workflow a real `Formula/lukuid-cli.rb` target to overwrite later with a versioned formula that points at signed release assets.

## Release model

The canonical long-term flow is:

1. `cli` release workflow builds macOS archives and SHA-256 files.
2. The same workflow renders a concrete `lukuid-cli.rb` formula from `cli/scripts/brew-formula.rb`.
3. If `HOMEBREW_TAP_REPOSITORY` and `HOMEBREW_TAP_TOKEN` are configured, the workflow updates `Formula/lukuid-cli.rb` in the tap repository automatically.

At that point the bootstrap source-build formula in this directory becomes a fallback scaffold and the release-generated formula becomes the install path users consume.
