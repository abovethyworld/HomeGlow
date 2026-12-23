# HomeGlow Fork — Index

This repository is a fork of [jherforth/HomeGlow](https://github.com/jherforth/HomeGlow), kept by decision on Dec 23, 2026.

The upstream project's README is untouched and remains upstream's. The fork's own code changes do reach into the upstream trees: files under `client/` and `server/` were changed for the features recorded in `FORK_CHANGES.md` (42 files in those two trees differ from the upstream merge-base, including `client/src/pages/FamilyBoard.jsx`, `server/services/appleCalDAV.js`, and the fork's migrations 37 to 41 in `server/migrations/`). This file indexes the fork and its own additions.

## Layout

- `client/` — upstream frontend, with the fork changes recorded in `FORK_CHANGES.md`
- `server/` — upstream backend, with the fork changes recorded in `FORK_CHANGES.md`
- `plugins/` — plugins
- `docs/` — upstream documentation
- `proxmox/` — deployment helpers
- `screenshots/` — project screenshots
- `README.md`, `CHANGELOG.md`, `CONTRIBUTING.md`, `LICENSE` — upstream project files, unchanged
- `client/` and `server/` files listed in `FORK_CHANGES.md` — upstream files changed by this fork; every such change is recorded there

## Our additions

- `FORK_CHANGES.md` — the fork's own record: every change made here, why it exists, and the idea upstream could take from it.
- `FEATURES.md` — this index.
- `tools/check-structure.sh` — structure guard (below).

Everything else in this repository is upstream HomeGlow, apart from the `client/` and `server/` changes recorded in `FORK_CHANGES.md`.

## Structure guard

`tools/check-structure.sh` lists the repository root and fails if any entry is not on its allowed list. The allowed list is every root entry present when the guard was added, plus `FEATURES.md` and `tools/`.

The guard keeps new files from landing loose at the root. To add a root entry on purpose, add it to the allowed list in the same change.
