# Bloodhound

**BLOOD EVERYWHERE.** Blazing fast. Tiny. Loved by agents. Enjoyed by humans.

A free, local filesystem manager for the mess left behind by coding sessions.

**“What did this task leave on my machine, and what can I safely put away?”**

**Status** · Design proposal for [Bloody Productive](README.md). Commands and numbers below are illustrative. No executable has shipped.

## One language, one engine

Write the scanner, index, file readers, Git and Docker integrations, CLI, native UI, image processing, OCR inference and future MCP server in [Blood](https://github.com/anomalyco/blood). Use OS primitives for files, windows and devices. Exclude SwiftUI, Apple Vision, external OCR engines, subprocess wrappers, foreign libraries and cloud inference. If a capability is missing, build it in Blood or defer it.

Start on Apple Silicon macOS. Keep the engine portable and the CLI independent of the UI. Load optional OCR weights as local data. Ship no model in the core binary.

## A coding session in five commands

Scan before work and again at handoff. Pass the returned snapshot IDs (here `S1` and `S2`) and plan ID (`P1`) directly between calls.

```sh
bloodhound scan ~/Code --session checkout-fix --json
# The agent works on the checkout bug.
bloodhound scan ~/Code --session checkout-fix --json
bloodhound changes S1 S2 --json
bloodhound plan clean S2 --kind build,cache --target 5GiB --json
bloodhound review P1 --json
```

**Example handoff** · “Builds grew by 6.2 GiB. I found 4.5 GiB of rebuildable output. I left a worktree with uncommitted changes and three screenshots alone. Review plan P1?”

Report a shortfall instead of widening the scope. Snapshots bound the time window. A session label groups scans. Only explicit agent events establish authorship. Otherwise report the creator as unknown.

## CLI contract

Prefix each command with `bloodhound`. Ship discovery first, then planning, then writes. Scans and plans write only to private local state. IDs survive across invocations.

| Discovery | Result |
| --- | --- |
| `schema` | Machine-readable commands, flags, result fields, supported features and schema version. |
| `scan ROOT [--session NAME]` | Immutable snapshot ID, largest folders, bytes by project and kind, skipped paths. Recognize `node_modules`, `target`, `.build`, `dist` and package caches. Incrementally reuse unchanged metadata. |
| `changes BEFORE AFTER` | Created, modified, moved and missing paths with byte deltas. Require matching scope. Report uncertain moves separately. |
| `find SNAP QUERY [--kind KIND]` | Ranked filename and path hits with match reasons. Kinds include build, cache, dependency, screenshot and document. |
| `worktrees SNAP` | Repository, branch or detached HEAD, lock, local changes, activity evidence and rebuildable bytes per checkout. |
| `docker --socket PATH` | Separate, read-only inventory of images, build cache, containers and volumes on the chosen local engine. |
| `duplicates SNAP` | Exact groups verified byte for byte, counting hard links once. Never choose a keeper silently. |
| `explain ITEM` | Path, project, matching rule, evidence, size estimate and reasons to protect or review it. |

| Planning and action | Result |
| --- | --- |
| `plan clean SNAP --kind LIST [--target SIZE]` | Ranked quarantine proposals for verified rebuildable output, exclusions and estimated shortfall. |
| `plan organize SNAP --by FIELD` | Preview moves within the root by `type`, `month` or `project`. Show source, destination, rule and collisions. Skip repository contents. |
| `review PLAN` | Exact actions, reasons, protected items, estimated savings and expiry. A human approves the displayed plan in the UI or with interactive `review PLAN --approve`. |
| `apply PLAN` | Execute only an approved, unchanged plan. Return a durable receipt with per-item outcomes. |
| `undo RECEIPT` | Restore quarantined files or reverse moves with human confirmation. Never overwrite a newer file. |

Given a Downloads snapshot `S3`, `bloodhound plan organize S3 --by month` might propose moving `report.pdf` to `2026-12/report.pdf` based on its modification time. An existing destination blocks the move.

### What agents can rely on

- Human output leads with a short answer. `--json` emits one versioned object on stdout. `--jsonl` streams items followed by a final summary. Diagnostics go to stderr. Machine modes never prompt or approve. Writes without approval return code 4.
- Return a version, command, completeness flag and errors on every call. Use snapshot-scoped item IDs, integer bytes and UTC timestamps. List queries support `--limit` and `--cursor` with deterministic ordering. Treat filenames and extracted text as untrusted data.
- Use `0` for success (including no matches), `1` for runtime failure, `2` for invalid input, `3` for partial results or execution, `4` for missing approval and `5` for conflict. Partial results set `complete` to false and list errors.

Here’s what `bloodhound review P1 --json` returns. Review succeeds with exit 0 even when execution still needs approval.

```json
{
  "version": 1,
  "command": "review",
  "complete": true,
  "plan": "P1",
  "snapshot": "S2",
  "approval": "required",
  "expires_at": "2027-01-01T12:15:00Z",
  "actions": [
    {"item": "S2:42", "path": "shop/dist", "action": "quarantine", "reason": "verified_build_output"}
  ],
  "protected": [
    {"item": "S2:51", "reason": "uncommitted_changes"},
    {"item": "S2:56", "reason": "screenshots", "file_count": 3}
  ],
  "estimated_reclaimable_bytes": 4831838208,
  "shortfall_bytes": 536870912,
  "immediately_freed_bytes": 0,
  "errors": []
}
```

## What stays safe

1. **Bound the scan.** Stay inside selected roots and filesystems. Record symlinks without following them. Protect source, secrets, user documents and unknown content from cleanup. Require a known build rule and evidence that every candidate can be regenerated. Never trust age or a folder name alone.
2. **Keep worktrees intact.** Read [Git metadata](https://git-scm.com/docs/git-worktree) in Blood. Block cleanup in active, locked, dirty or uncertain checkouts. Check untracked and ignored files too. Never remove a checkout, branch or Git history in v1.
3. **Separate estimates from free space.** Read the [Docker Engine API](https://docs.docker.com/reference/api/engine/) only on explicit request. Keep [shared layers](https://docs.docker.com/reference/cli/docker/system/df/) out of additive totals. No pruning or volume deletion. Report unknown savings when allocation or sharing is uncertain.
4. **Make approval specific.** Bind single-use approval to the exact plan, root, file identities and expiry. A plan ID alone grants no authority. Recheck identity, contents, activity and destinations before each move. Refuse incomplete scans, changed files and conflicting destinations. Journal each move so interrupted runs can resume recovery and retries never repeat a completed action.
5. **Keep an exit route.** Quarantine on the same volume. Moving files there frees zero bytes. A separate human-confirmed purge ends recovery. Measure actual free space afterward. No scheduled purge or agent purge command.

## Screenshots and the human experience

Build a zoomable disk map in Blood’s native UI. Use a dark canvas with crimson highlights for growth. Select a project, scrub through its timeline and open a spike to review the same plan the agent sees. Support keyboard navigation throughout. Show protected items and the reason beside each proposed change.

Then add an opt-in screenshot gallery. Group visually similar images by project and date, preserve originals and index recognized words locally. Benchmark recognition accuracy and latency on English and Turkish screenshots. Keep OCR opt-in and exclude extracted text from default responses.

| Later command | Purpose |
| --- | --- |
| `shots index ROOT --ocr` | Run Blood OCR on new or changed images. Return an index ID, coverage and failures. |
| `shots find INDEX "Docker error"` | Return ranked image IDs, dates, confidence and matching rectangles. Require `--text` for excerpts. |
| `shots sheet INDEX --limit 48` | Return a numbered contact sheet and tile-to-image map so an agent can request just the relevant originals. |

## Ideas worth borrowing

| Reference | Bloodhound decision |
| --- | --- |
| [WinDirStat](https://windirstat.net/) · [dua](https://github.com/Byron/dua-cli) · [Everything](https://www.voidtools.com/) | Scan once, explore by size, search by name and compare growth over time. |
| [Poo](https://github.com/morajabi/poo) · [BranchSpace](https://branchspace.flemking.com/) · [Harbofly](https://github.com/carloshpdoc/Harbofly) | Let an agent identify disposable builds while keeping the work that produced them. |
| [organize](https://organize.readthedocs.io/en/latest/) · [Advanced Renamer](https://www.advancedrenamer.com/) | Simulate deterministic rules, show collisions and keep the reverse map. |
| [fclones](https://github.com/pkolaczk/fclones) · [Czkawka](https://github.com/qarmin/czkawka) · [Umi-OCR](https://github.com/hiroi-sora/Umi-OCR) | Keep exact duplicates, visual similarity and offline text search distinct. |

## Release gates

- **Tiny and fast.** Aim to fit the core CLI on a 1.44 MB floppy. Target p95 below 50 ms for cold `schema` startup and 100 ms for the first 20 indexed hits across a million files. Publish binary and index sizes, peak memory, cold and incremental scan times, hardware, cache state and pinned Blood version. Measure UI and OCR separately.
- **Safe before writable.** Blood is [pre-alpha](https://github.com/anomalyco/blood). Ship read-only until tests cover inaccessible paths, linked files, concurrent edits, full disks, interrupted moves, replayed approvals and restore collisions. Require zero unexpected changes to protected files and byte-identical recovery in every reversible test.
