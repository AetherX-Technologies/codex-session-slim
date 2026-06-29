# codex-session-slim

[English](./README.md)

`codex-session-slim` 用来清理过大的 Codex CLI 历史会话，避免旧项目
resume 时向 `/v1/responses` 发送超大请求。

它包含两个命令：

- `codex-session-slim`：扫描并瘦身 Codex rollout JSONL 历史文件。
- `codex-safe`：启动 Codex 前先检查当前项目是否存在过大的历史会话。

这个工具适合截图、预览图、长日志、大量工具输出、或者中断 turn 很多的项目。
这些历史很容易膨胀到几十 MB，resume 后可能导致 `502` 或 Cloudflare `524`。

## 安装

```bash
git clone https://github.com/AetherX-Technologies/codex-session-slim.git
cd codex-session-slim
./install.sh
```

默认安装到 `~/.local/bin`。

请确认 `~/.local/bin` 已经在 `PATH` 里。

## 用法

只预览，不改文件：

```bash
codex-session-slim --project /Volumes/SN770Coder/documents/ppt培训改写 --dry-run
```

真正修复。执行前会自动备份到 `~/.codex/backups/`：

```bash
codex-session-slim --project /Volumes/SN770Coder/documents/ppt培训改写 --apply
```

在项目目录里安全启动 Codex：

```bash
cd /Volumes/SN770Coder/documents/ppt培训改写
codex-safe --yolo
```

如果发现当前项目有大历史，`codex-safe` 会打印推荐的
`codex-session-slim ... --apply` 命令，短暂等待后再启动 Codex。

## 它会改什么

`codex-session-slim` 处理的是下面目录里的 Codex rollout JSONL：

```text
~/.codex/sessions/
```

它会保留用户消息、助手消息、任务事件和正常会话结构，只把大型工具输出替换成短摘要。

它还可以：

- 移除旧历史里的 encrypted reasoning payload；
- 清掉 compacted 记录里的大型 `replacement_history` 数组；
- 如果最新 turn 被中断，补一个 `task_complete`；
- 暂停对应 session 的 active goal。

实际写入前会先备份。

## 常用参数

```bash
codex-session-slim --project <path> --dry-run
codex-session-slim --project <path> --apply
codex-session-slim --session <session-id-or-rollout-fragment> --dry-run
codex-session-slim --all --min-size-mb 5 --dry-run
```

`codex-safe` 可用的环境变量：

```bash
CODEX_REAL_BIN=/path/to/codex
CODEX_SESSION_SLIM_BIN=/path/to/codex-session-slim
CODEX_SAFE_LIMIT_MB=5
CODEX_SAFE_GRACE_SECONDS=3
```

## 许可证

MIT。见 [LICENSE](./LICENSE)。
