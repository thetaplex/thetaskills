# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed

- `manage-docket`: `.ics` events are written in UTC, so calendars in another time zone show the right hour. New `--tz` option.

## [0.4.0] - 2026-11-18

### Added

- `codebase-to-deck` skill: turns a codebase into a Marp and PDF slide deck in the ThetaPlex theme, with an FAQ after each part. Builds on codebase-to-course.
- `source-triage` skill and its source ledger, `sources.py`: stable `[S#]` keys (`add`, `list`), notes that may cite only registered keys (`note`), a draft's References from the ledger (`refs`), and a draft check for unknown keys, TODO lines left and, with `--words MIN-MAX`, the length (`check`).
- `book-research` skill: intake questions in the first session, then one research file per chapter, filled over many sessions with source keys.
- `write-ste` skill: the ASD-STE100 Simplified Technical English rules and a script that checks the measurable ones.
- `manage-docket` skill: tasks, events, decisions and notes in `docket/docket.json` with `[D#]` keys, and RFC 5545 `.ics` export.

### Changed

- The repository publishes only skills that add a script, a check or state that a capable model lacks.

## [0.3.0] - 2026-11-10

### Added

- `open-source-ready`: checks that private vulnerability reporting is on, and offers to turn it on.

## [0.2.0] - 2026-11-10

### Added

- `open-source-ready` skill: gets a GitHub repo ready to make public using its owner's conventions, and stops before the visibility change.
- `vibe-scaffold` docs: a "Without an agent" section on running `setup.sh` and `bootstrap.sh` directly.

## [0.1.1] - 2026-11-10

### Changed

- `vibe-scaffold`: when the project is in another folder, the agent ends with the exact `cd … && <agent>` command to continue there.
- `vibe-scaffold` setup installs the latest release of superpowers, ponytail and rtk (when built with cargo) instead of their latest commit.

## [0.1.0] - 2026-11-09

First release.

### Added

- `vibe-scaffold` skill: scaffolds a repo with git, OpenSpec specs and an `AGENTS.md` wired for superpowers, ponytail, rtk and headroom, then plans the first feature.
- Manifests for pi, Claude Code, Codex and the `.agents` marketplace, and `scripts/install.sh` for other agents.

[Unreleased]: https://github.com/thetaplex/thetaskills/compare/v0.4.0...HEAD

[0.4.0]: https://github.com/thetaplex/thetaskills/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/thetaplex/thetaskills/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/thetaplex/thetaskills/compare/v0.1.1...v0.2.0
[0.1.1]: https://github.com/thetaplex/thetaskills/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/thetaplex/thetaskills/releases/tag/v0.1.0
