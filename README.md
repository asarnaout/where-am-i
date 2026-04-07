# where-am-i

Adds a status line to Claude Code that shows your current working directory and git branch.

<p align="center">
  <img src="./where-am-i.png" alt="where-am-i status line screenshot">
</p>

## Setup

Requires Python 3 (or Python 2) installed and available on your PATH.

### Global (all projects)

Writes to `~/.claude/settings.json` so the status line appears in every project.

**Windows:**
```
add-statusline-global.bat
```

**Linux / macOS / WSL / Git Bash:**
```
bash add-statusline-global.sh
```

### Per-project

Writes to `.claude/settings.json` in the directory where the script lives. Useful if you only want it for a specific repo, or want to override the global setting.

**Windows:**
```
add-statusline.bat
```

**Linux / macOS / WSL / Git Bash:**
```
bash add-statusline.sh
```

## Or Do It Yourself

If you prefer not to run the scripts, you can manually add the following to your `settings.json` (either `~/.claude/settings.json` for global or `.claude/settings.json` for per-project):

```json
"statusLine": {
  "type": "command",
  "command": "cat > /dev/null; echo \"$(pwd) | $(git rev-parse --abbrev-ref HEAD 2>/dev/null)\""
}
```

## Notes

- If `settings.json` already exists with other settings, they are preserved.
- If the file is empty or missing, it will be created.
- Project-level settings override global settings.
