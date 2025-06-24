# Zsh Configuration

This directory contains a modular zsh configuration that's organized for maintainability and extensibility.

## Structure

- `00-options.zsh` - Core zsh options, history settings, and shell behavior
- `01-exports.zsh` - Environment variables, PATH modifications, and tool initialization
- `02-aliases.zsh` - Command aliases and shortcuts
- `03-completion.zsh` - Completion system configuration and styles
- `04-keybindings.zsh` - Key bindings and input handling
- `05-prompt.zsh` - Custom prompt configuration with git integration
- `99-integrations.zsh` - External tool integrations (fzf, direnv, zoxide, etc.)

## Custom Functions

Located in the `functions/` directory:

- `mkcd` - Create a directory and cd into it
- `extract` - Extract various archive formats
- `ff` - Find files by name (case insensitive)

## Key Features

### Aliases
- Navigation: `~`, `ws`, `..`, `...`
- Git shortcuts: `g`, `gs`, `ga`, `gc`, `gp`, etc.
- Development: `code.`, `serve`, `py`, `pip`
- System: `reload`, `c`, `h`

### Git Integration
- Prompt shows current branch and status
- Green for clean branches, red for dirty branches

### Smart Completion
- Case-insensitive matching
- Menu selection
- Caching for better performance
- Colorized output

### History
- 10,000 commands stored
- Shared between sessions
- Duplicate removal
- Ignores commands starting with space

### Key Bindings
- Emacs-style editing
- Ctrl+R for history search
- Ctrl+O to go up a directory
- Enhanced word movement

## Tool Integrations

The configuration automatically detects and integrates with:
- fzf (fuzzy finder)
- direnv (directory environments)
- zoxide (smart cd)
- mise (version manager)
- OrbStack (Docker alternative)

## Usage

The configuration is automatically loaded by `.zshrc`. To reload after making changes:

```bash
reload
```

Or restart your terminal.
