# My Codex And Claude Skills

This repository is a portable backup of my local agent skills for both Codex and Claude Code.

It is designed for one-command, incremental setup on a new machine: install the skills that are in this repository while keeping any extra skills that already exist on the target machine.

## Quick Install

Install both Codex and Claude skills:

```bash
git clone https://github.com/nirvana929/myskills.git
cd myskills
./install.sh
```

Install only Codex skills:

```bash
./install.sh codex
```

Install only Claude skills:

```bash
./install.sh claude
```

Restart Codex or Claude Code after installation so the skills list reloads.

## What This Repository Contains

```text
codex-skills/   -> backup of ~/.codex/skills
claude-skills/  -> backup of ~/.claude/skills
install.sh      -> incremental installer
```

## Incremental Install Behavior

The installer copies repository skills into the target skills directory:

```bash
~/.codex/skills
~/.claude/skills
```

It does not delete extra skills already present on the target machine.

If a skill with the same name already exists, files from this repository overwrite that skill's matching files. Before copying, the installer creates a timestamped backup:

```bash
~/.codex/skills.backup.YYYYMMDD-HHMMSS
~/.claude/skills.backup.YYYYMMDD-HHMMSS
```

## Custom Home Directories

Use `CODEX_HOME` or `CLAUDE_HOME` if your tools use non-default locations:

```bash
CODEX_HOME=/path/to/.codex ./install.sh codex
CLAUDE_HOME=/path/to/.claude ./install.sh claude
```

## Updating This Repository From This Machine

From a machine that has the latest local skills:

```bash
rsync -a --copy-links ~/.codex/skills/ ./codex-skills/
rsync -a --copy-links ~/.claude/skills/ ./claude-skills/
find ./codex-skills ./claude-skills -type d -name node_modules -prune -exec rm -rf {} +
git status
git add codex-skills claude-skills README.md install.sh
git commit -m "Update Codex and Claude skills"
git push
```

`--copy-links` is used so symlinked skills are stored as real files in the repository and can be restored on machines that do not share the same local paths.

`node_modules` directories are intentionally removed before committing. If a skill contains a `package.json`, install its dependencies on the target machine when needed.

## What This Does Not Migrate

This repository only migrates skills. It does not install Codex or Claude Code, log you in, copy API keys, copy MCP credentials, or migrate machine-specific files such as sessions, logs, caches, histories, or auth files.

If a skill depends on external CLIs or services, install and authenticate those tools separately on the target machine.
