# arcanumruna/tap

Homebrew formulae and Scoop manifests for the Arcanum command-line tools, installed from the public
release assets of this repository.

| Tool | What it is | Platforms |
|---|---|---|
| `arcanum` | Platform CLI for Arcanum: auth, projects, config and services | macOS, Linux, Windows (Scoop) |
| `arcanum-mcp` | MCP server that lets an AI agent operate Arcanum; available from its first release | macOS, Linux, Windows (Scoop) |
| `rune` | Command-line client for Rune: QL console, schemas, catalog and security | macOS, Linux, Windows (Scoop; stays at 0.1.12, which cannot connect to Rune 0.6 or newer) |

## Install (macOS and Linux)

```sh
brew install arcanumruna/tap/arcanum
brew install arcanumruna/tap/rune
brew install arcanumruna/tap/arcanum-mcp   # from its first release
```

Upgrade and uninstall:

```sh
brew update && brew upgrade arcanumruna/tap/arcanum arcanumruna/tap/rune
brew uninstall arcanumruna/tap/arcanum arcanumruna/tap/rune
```

homebrew-core has an unrelated `rune` formula: always use the full name `arcanumruna/tap/rune`, and uninstall
the core one first if you have it (both install a `rune` binary).

Requirements:

- macOS 13.3 or later.
- Linux: glibc 2.35 (Ubuntu 22.04, Debian 12) or newer; `rune` also needs `libuuid1` (present on standard
  installs; `apt install libuuid1` on minimal images).

## Install (Windows)

Not yet tested on Windows.

```powershell
scoop bucket add arcanum https://github.com/arcanumruna/homebrew-tap
scoop install arcanum/arcanum
scoop install arcanum/rune
scoop install arcanum/arcanum-mcp   # from its first release
```

## Manual download

Every release (`arcanum-v<version>`, `arcanum-mcp-v<version>`, `rune-v<version>`) lists its archives
(`<tool>-<version>-<os>-<arch>.tar.gz`, `.zip` on Windows) and a `SHA256SUMS` file under
[Releases](https://github.com/arcanumruna/homebrew-tap/releases). Download the archive and `SHA256SUMS` into one directory and verify:

```sh
shasum -a 256 -c --ignore-missing SHA256SUMS
```

## Licence

`arcanum` and `arcanum-mcp` are under the Arcanum Realms Community License v2.0; their archives hold it as `LICENSE`,
from the first release that ships it.

## Maintainers

`scripts/publish.sh publish <arcanum|arcanum-mcp|rune> <version> <dist-dir>` turns a directory of release archives plus
`SHA256SUMS` into a GitHub Release of this repository and regenerates the formula (and the Scoop manifest),
then commits and pushes them. `scripts/publish.sh rerender <arcanum|arcanum-mcp|rune> <version> <dist-dir>` regenerates
the files of an already published release without touching it. A published release is never overwritten.
The `arcanum` and `arcanum-mcp` formulas say `license :cannot_represent` when the release's linux-amd64 archive holds
`LICENSE`.
`scripts/test-publish.sh` runs the tests (no network).

`RUNE_RELEASE_WITHOUT_WINDOWS=<version>` publishes exactly that `rune` version without a Windows zip: the release notes
must say `No Windows build in this release`, and `bucket/rune.json` is kept, after a check that the published release it
points at still holds its zip.

CI publishing: the release pipelines (Woodpecker) clone this repository and run
`scripts/ci-publish.sh <arcanum|arcanum-mcp|rune> <version> <dist-dir>` with the release token (Woodpecker global secret `release_token`, contents write on this repo) in `GH_TOKEN`. It installs a pinned
`gh` if missing, takes the commit identity from the token's user, authenticates git through environment only (the header is scoped to github.com), and
calls `publish.sh publish` with `PUBLISH_TRAILER` empty (no commit trailer). `PUBLISH_TRAILER` unset keeps the
default trailer; any other value is written as the trailer line.

If another release pushes to `main` between the check and the push (two release pipelines may run at the
same time), `publish.sh` replays its one commit on top of the new `main` and pushes once more, but only if the managed
files still render exactly as intended. Otherwise it leaves the release as a draft and a rerun resumes it.

Releases named `rune-cli-vX.Y.Z` are drafts made by the rune CLI release process to stage the macOS archive; they are
not published by `publish.sh` (which uses `rune-vX.Y.Z`) and are deleted by the pipeline after a successful publish.
