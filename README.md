# Corint Homebrew Tap

Install the Codel command-line tool on macOS or Linux with glibc.
The formula supports Intel x64 and ARM64.

```sh
brew install corintai/tap/codel
codel --version
codel init --policy demo
codel test --policy demo
```

Upgrade with `brew update && brew upgrade corintai/tap/codel`.
Uninstall with `brew uninstall corintai/tap/codel`.

## Updating the formula

[Update Codel](.github/workflows/update-codel.yml) checks the latest
[public release](https://github.com/corintai/Codel/releases/latest) every
six hours and on manual dispatch. It verifies the four archive checksums
before updating [Formula/codel.rb](Formula/codel.rb). Allow Actions to
write to this repository's main branch. No cross-repository token is needed.

Run `python3 scripts/update-codel.py --check` to verify the committed formula.
For an offline check, add `--release-dir PATH` pointing to a directory
containing `version.json`, `SHA256SUMS` and the four CLI archives.
