# Changelog

All notable changes to this project are documented in this file. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses
[semantic versioning](https://semver.org/spec/v2.0.0.html).

## [0.2.1] - 2026-08-26

### Added

- A recorded demo in `docs/demo`, shown in the README and in the package gallery through the
  `video` and `image` fields in `package.json`.

## [0.2.0] - 2026-08-21

### Added

- A system prompt note in Graphite repositories, telling the model to use the `graphite` tool
  instead of `git` or `gt` in a shell. It is added through the host's `before_agent_start` event,
  only once per prompt, and only where repository detection succeeds. Detection failures are
  remembered for five minutes, so other repositories keep running no extra commands.

## [0.1.1] - 2026-08-19

### Fixed

- A command whose output passes the 2 MB capture limit now reports that limit as the cause. It
  previously looked like a failed spawn, which blamed `gt` for being missing from PATH and
  discarded the repository capability cache.

## [0.1.0] - 2026-08-19

### Added

- One `graphite` tool with `inspect`, `checkout`, `create`, `modify_commit`, `modify_amend`,
  `squash`, `fold`, `rename`, `move`, `restack`, `delete`, `continue`, and `abort`, each with
  preconditions and postconditions that verify the repository before and after Graphite runs.
- Repository detection with an on-disk cache in Git's administrative directory.
- Deterministic test suites and a real Git and Graphite integration suite.
- Operations, safety, and development documentation under `docs/`.
- Oh My Pi marketplace catalog at `.omp-plugin/marketplace.json`.
- Release workflow publishing through npm trusted publishing (OIDC), with no long-lived token,
  and Dependabot updates for GitHub Actions and development dependencies.

Published manually to create the package on npm, which trusted publishing cannot do. Every later
version is published by the release workflow.
