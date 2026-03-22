# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Installation

```bash
git clone <repo> ~/workspace/dotfiles
cd ~/workspace/dotfiles
./install.sh   # creates symlinks: ~/.zshrc, ~/.zprofile
```

After install, reload the shell:
```bash
source ~/.zshrc
```

On first load, znap auto-clones itself to `~/.local/share/zsh-snap`.

## Architecture

`.zshrc` globs and sources all `.config/zsh/*.zsh` files in alphabetical order. Load order is significant:

| File | Purpose |
|------|---------|
| `00-znap.zsh` | Bootstraps [znap](https://github.com/marlonrichert/zsh-snap) — must load first |
| `01-exports.zsh` | PATH, env vars, `fpath`, autoloaded functions |
| `02-aliases.zsh` | Shell aliases |
| `03-completion.zsh` | `compinit` and `zstyle` completion config |
| `04-keybindings.zsh` | Key bindings |
| `05-prompt.zsh` | Prompt fallback (overridden by starship if installed) |
| `99-integrations.zsh` | External tool hooks (starship, fzf, direnv, zoxide, OrbStack) |
| `local.zsh` | Machine-specific secrets and overrides — **gitignored, not committed** |

`local.zsh` is sourced last (alphabetically after `99-`). Add secrets (tokens, machine-specific exports) there.

## Plugin management (znap)

Use `znap eval <name> '<cmd>'` instead of `eval "$(<cmd>)"` — output is cached for faster startup. All existing tool integrations already use this pattern.

To add a zsh plugin:
```zsh
znap source <github-user>/<repo>
```

## Custom functions

Autoloaded from `.config/zsh/functions/`: `extract`, `ff`, `mkcd`.

## Claude Code installations

There are two `claude` binaries on this machine:

- `/Applications/cmux.app/Contents/Resources/bin/claude` — bundled with cmux, updated with cmux
- `/Users/sungjoonpark/.local/bin/claude` — standalone CLI install (e.g. via npm)

The cmux one currently takes precedence in PATH. Having both can cause version drift. Consider keeping only one; remove the standalone with `rm ~/.local/bin/claude` if cmux is preferred.
