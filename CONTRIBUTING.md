# Contributing to Screencap

[Report a bug or suggest a feature](https://github.com/yahorbarkouski/screencap/issues/new/choose). Describe what you were trying to do and give one example. If a change could expose someone’s data, [report it privately](.github/SECURITY.md).

## Build and test

Use an Apple Silicon Mac with macOS 26 or later and full Xcode 26 installed at `/Applications/Xcode.app`. From the repository root, run these commands.

```bash
scripts/verify.sh
SCREENCAP_SIGNING_IDENTITY=- scripts/build-app.sh
```

The first command builds the debug app and OCR helper, runs the tests and checks the release build. The second creates `build/Screencap.app` with an ad hoc signature, so you can build without the maintainer’s signing certificate.

The local build uses the same data folder as the installed app. Use a separate macOS user with sample data for manual tests. See the [development guide](docs/development.md) for the command-line modes and test stores.

## Send a change

- Start a branch from `main`. Keep each pull request focused on one problem.
- For a bug fix, add a test that reproduces the problem where possible. Use invented names, URLs, screen text and window titles in tests and examples.
- Explain the behaviour before and after the change and list what you tested. For a UI change, a screenshot with sample data helps.
- Leave real captures, history databases, logs and keys out of Git and GitHub.

The [code of conduct](CODE_OF_CONDUCT.md) applies to issues, reviews and other project discussions.
