# Multi-Agent Workflow

[中文](README.md)

A reusable multi-agent collaboration workflow: the user and Hermes define and approve each round, a coordinator (WorkBuddy or Claude Code) dispatches AGY for development and Codex for independent review inside Orca, collects the original result cards, summarizes, and stops for user acceptance.

## Why

- Approve once per round instead of manually relaying cards and launching each executor
- Fixed roles with hard boundaries: on blockers, stop and report, never take over another role
- Development, review, and summary each produce an original result card traceable to artifacts and checks
- Explicit stop conditions for failures, timeouts, and scope conflicts; no automatic next round

## Roles

| Role | Responsibility |
|---|---|
| User | Direction, approval, acceptance |
| Hermes | Requirements, drafting cards, recording approval, acceptance report |
| Coordinator | Dispatch, observe, verify handoffs, summarize (never develops or reviews) |
| AGY | Develops per card, self-tests, writes its completion card |
| Codex | Independently reviews actual artifacts, writes its review card |
| Orca | Hosts CLI sessions, dispatch, and status display |

## Core principles

1. **Runtime access is not task authorization.** Full-access mode only reduces tool friction; scope is still bounded by the approved cards.
2. **Original files are the handoff.** Executors read the cards themselves; summaries never replace them.
3. **Evidence before status.** A sent command, a running process, a new file, or exit code 0 alone never proves delivery.
4. **No automatic continuation.** Approval covers one round only.

## Quick start

1. Copy the four input cards from `templates/` into your project's `control/` directory.
2. Fill in paths, round id, and scope; record SHA-256 hashes in the approval record.
3. After user approval, the coordinator runs one round per `docs/round-lifecycle.md`.
4. Result cards land in `outputs/`; after the summary, stop and wait for user acceptance.

## Docs

- [Full PRD (Chinese)](docs/PRD.md)
- [Roles and boundaries](docs/roles-and-boundaries.md)
- [Round lifecycle](docs/round-lifecycle.md)
- [Orca setup](docs/orca/setup.md)

## Status

v0.1: specification and templates. The workflow has basically run through in a pilot project; final successful commands and full-round evidence are still being archived and re-verified. Unverified options are explicitly marked in the docs.

## License

MIT
