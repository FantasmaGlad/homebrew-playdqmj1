# Contributing

The rules are those of PlayDQMJ1: [FantasmaGlad/playdqmj1-client, CONTRIBUTING.md](https://github.com/FantasmaGlad/playdqmj1-client/blob/main/docs/CONTRIBUTING.md). Contributions are accepted under the [MIT license](../LICENSE). Vulnerabilities: [SECURITY.md](SECURITY.md).

`Casks/playdqmj1.rb` is written by `scripts/write-cask.sh`: a change of the cask is a change of this script, followed by `scripts/admit-cask.sh v0.1.1` with the current version.

The checks a pull request must pass here, with [gh](https://cli.github.com) signed in, GnuPG, `jq` and the tools of `ci.yml` installed:

```bash
.github/scripts/admit-release-test.sh
.github/scripts/latest-release-test.sh
.github/scripts/advance-main-test.sh
.github/scripts/mirror-test.sh
scripts/write-cask-test.sh
scripts/admit-cask.sh "v$(scripts/version.sh)"
git diff --exit-code
git ls-files -z '*.sh' | xargs -0 shellcheck --external-sources
actionlint
zizmor --persona auditor --offline .github
```

`scripts/try-cask.sh` installs, updates and removes the cask: it needs a Mac where PlayDQMJ1 is not installed.

## A new version

`update.yml` runs every six hours:

| Job | Work | Rights |
| :--- | :--- | :--- |
| `decide` | Compares the cask with the latest release of playdqmj1-client, refuses an older one | Read |
| `write` | Admits both disk images, then writes the cask | Read |
| `commit` | Commits the cask to a branch, starts `ci.yml` and `dependencies.yml` on it, waits, states their results on the commit, then advances `main` | Write |

`admit-release.sh` admits a disk image only if `SHA256SUMS` is signed by the release key, its checksum is exact and its attestation names `release.yml` of playdqmj1-client at the same tag. `ci.yml` admits it again and installs it on both architectures.

`advance-main.sh` refuses any change outside `Casks/playdqmj1.rb`, and `main` only moves forward, to a commit whose checks all succeeded. A failure leaves `main` as it is.

The files of `.github/scripts/` and the release key are the same in [playdqmj1-overlay](https://github.com/FantasmaGlad/playdqmj1-overlay), those of the admission also in [playdqmj1-packages](https://github.com/FantasmaGlad/playdqmj1-packages).
