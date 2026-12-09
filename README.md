# Homebrew tap for Rodela Check

Install `rodelacheck` from this tap:

```bash
brew tap rodela-ai/rodelacheck
brew trust --formula rodela-ai/rodelacheck/rodelacheck
brew install rodela-ai/rodelacheck/rodelacheck
rodelacheck version
```

Homebrew 6 requires explicit trust for third-party taps. `brew trust` only trusts the `rodelacheck` formula from this tap.

The formula downloads the official release archives from `rodela-ai/rodelacheck` and verifies their SHA256. It supports macOS Intel, macOS Apple Silicon, Linux amd64 and Linux arm64.
