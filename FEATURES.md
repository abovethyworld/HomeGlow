# HomeGlow Fork — Index

This repository is a fork of [jherforth/HomeGlow](https://github.com/jherforth/HomeGlow), kept by decision on Dec 23, 2026.

The upstream project's code and README are untouched and remain upstream's. This file only indexes the fork and its own additions.

## Layout

- `client/` — upstream frontend
- `server/` — upstream backend
- `plugins/` — plugins
- `docs/` — upstream documentation
- `proxmox/` — deployment helpers
- `screenshots/` — project screenshots
- `README.md`, `CHANGELOG.md`, `CONTRIBUTING.md`, `LICENSE` — upstream project files, unchanged

## Our additions

- `FORK_CHANGES.md` — the fork's own record: every change made here, why it exists, and the idea upstream could take from it.
- `FEATURES.md` — this index.
- `tools/check-structure.sh` — structure guard (below).

Everything else in this repository is upstream HomeGlow.

## Structure guard

`tools/check-structure.sh` lists the repository root and fails if any entry is not on its allowed list. The allowed list is every root entry present when the guard was added, plus `FEATURES.md` and `tools/`.

The guard keeps new files from landing loose at the root. To add a root entry on purpose, add it to the allowed list in the same change.
