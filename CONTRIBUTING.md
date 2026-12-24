# Contributing to ARA 4039 · Guide

Thanks for helping improve the Guide agent for Baby Shower celebrations!

## Setup

- Install Crystal and Node.js 20+.
- Clone the repository and open `index.html` in a browser for the web app.

## Checks

Run both test suites before opening a pull request:

```sh
crystal spec
node tests/run.mjs
```

## Guidelines

- **Crystal is the primary language.** Core logic lives in `src/ara4039.cr`; keep the web layer thin.
- **Trilingual:** keep EN/PT/ES strings in sync across the READMEs, `docs/guide.md` and `examples/scenarios.md`.
- **Local-first:** do not add network calls or trackers; celebration data stays on the device.
- Keep commits small and descriptive, and update `CHANGELOG.md` for user-visible changes.
