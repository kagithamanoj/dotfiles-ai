# dotfiles-ai

Developer environment configuration optimized for AI/ML workflows. This repository manages shell aliases, environment exports, productivity functions, and editor settings for a streamlined development experience.

## Directory Structure

```text
dotfiles-ai/
├── shell/
│   ├── .aliases         # Git, Docker, Python, and GPU shortcuts
│   ├── .exports         # CUDA, HF, and LangChain environment variables
│   └── .functions       # Automations for project init and API management
├── editor/
│   ├── vscode-settings.json  # Optimized Python/ML settings
│   └── extensions.json       # Required extensions list
├── git/
│   ├── .gitconfig-ai         # Git aliases and global config
│   └── .gitignore_global     # Global ignores for secrets and models
└── install.sh                # Main installation script
```

## Installation

```bash
# Clone and execute the installer
git clone https://github.com/kagithamanoj/dotfiles-ai.git
cd dotfiles-ai
chmod +x install.sh
./install.sh

# Refresh shell
source ~/.zshrc
```

## Highlights

- **Shell Aliases**: Quick access to Python venv creation (`mkvenv`), Git shortcuts, and local model management.
- **Workflow Functions**: `ml-init` for scaffolding new projects, and `check-keys` for verifying environment secrets.
- **Security**: Designed for local API key management in `~/.env.local` to prevent accidental credential leakage.

## Manual Configuration

Individual components can be sourced directly in your `.zshrc`:

```bash
source /path/to/dotfiles-ai/shell/.aliases
source /path/to/dotfiles-ai/shell/.exports
source /path/to/dotfiles-ai/shell/.functions
```

---

**Manoj Kumar Kagitha**
[GitHub](https://github.com/kagithamanoj)