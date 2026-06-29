# codex-session-slim

[中文说明](./README.zh-CN.md)

`codex-session-slim` trims bloated Codex CLI session history so old projects do
not resume with huge `/v1/responses` requests.

It includes two commands:

- `codex-session-slim`: inspect and slim large Codex rollout JSONL files.
- `codex-safe`: a small Codex launcher that checks the current project before
  starting Codex.

This is useful for projects that generate screenshots, previews, long logs,
large tool outputs, or interrupted Codex turns. Those histories can grow to
tens of megabytes and trigger `502` or Cloudflare `524` errors when resumed.

## Install

```bash
git clone https://github.com/AetherX-Technologies/codex-session-slim.git
cd codex-session-slim
./install.sh
```

By default this installs both commands into `~/.local/bin`.

Make sure `~/.local/bin` is in your `PATH`.

## Usage

Preview only:

```bash
codex-session-slim --project /Volumes/SN770Coder/documents/ppt培训改写 --dry-run
```

Apply the repair. A backup is created automatically under
`~/.codex/backups/`.

```bash
codex-session-slim --project /Volumes/SN770Coder/documents/ppt培训改写 --apply
```

Start Codex safely from a project directory:

```bash
cd /Volumes/SN770Coder/documents/ppt培训改写
codex-safe --yolo
```

If large matching sessions are found, `codex-safe` prints the recommended
`codex-session-slim ... --apply` command, waits briefly, then starts Codex.

## What It Changes

`codex-session-slim` works on Codex rollout JSONL files under:

```text
~/.codex/sessions/
```

It preserves user and assistant messages, task events, and normal session
structure while replacing large tool outputs with compact summaries.

It can also:

- remove encrypted reasoning payloads from old history;
- strip large `replacement_history` arrays from compacted records;
- append a `task_complete` event if the latest turn was interrupted;
- pause an active goal for the matching session.

Backups are written before applying changes.

## Common Options

```bash
codex-session-slim --project <path> --dry-run
codex-session-slim --project <path> --apply
codex-session-slim --session <session-id-or-rollout-fragment> --dry-run
codex-session-slim --all --min-size-mb 5 --dry-run
```

Useful environment variables for `codex-safe`:

```bash
CODEX_REAL_BIN=/path/to/codex
CODEX_SESSION_SLIM_BIN=/path/to/codex-session-slim
CODEX_SAFE_LIMIT_MB=5
CODEX_SAFE_GRACE_SECONDS=3
```

## License

MIT. See [LICENSE](./LICENSE).
