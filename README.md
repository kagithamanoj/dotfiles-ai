# ⚙️ dotfiles-ai

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Shell](https://img.shields.io/badge/Shell-zsh-green)](https://www.zsh.org/)
[![VS Code](https://img.shields.io/badge/Editor-VS_Code-blue)](https://code.visualstudio.com/)

> Developer environment configuration for AI/ML workflows — shell aliases, VS Code settings, git config, and productivity functions.

## 🎯 What's Inside

```
dotfiles-ai/
├── shell/
│   ├── .aliases         # 50+ shortcuts (git, docker, python, GPU, ollama)
│   ├── .exports         # Environment variables (CUDA, HF, Python, LangChain)
│   └── .functions       # ml-init, ask, load-secrets, count-tokens, check-keys
├── editor/
│   ├── vscode-settings.jsonc   # Python/ML optimized settings
│   └── extensions.jsonc        # 25+ recommended extensions
├── git/
│   ├── .gitconfig-ai           # Aliases, merge settings, defaults
│   └── .gitignore_global       # Secrets, models, data, caches
└── install.sh                  # One-step setup
```

## 🚀 Quick Start

```bash
git clone https://github.com/kagithamanoj/dotfiles-ai.git
cd dotfiles-ai
chmod +x install.sh
./install.sh
source ~/.zshrc
```

## ⚡ Highlights

### Shell Aliases
```bash
mkvenv          # Create & activate Python venv
gs / ga / gc    # Git shortcuts
ollama-run      # Start Ollama models
gpu             # nvidia-smi
torch-check     # Verify PyTorch + CUDA
dcup / dcdown   # Docker Compose up/down
```

### Shell Functions
```bash
ml-init myproject      # Create ML project with standard structure
ask "explain LoRA"     # Chat with GPT-4o-mini from terminal
ask-local "hello"      # Chat with local Ollama model
load-secrets           # Load API keys from ~/.env.local
check-keys             # Show which API keys are set
count-tokens file.md   # Count tokens using tiktoken
```

### Security
- API keys stored in `~/.env.local` (never committed)
- Global gitignore blocks `.env`, model files, data
- `PIP_REQUIRE_VIRTUALENV=true` prevents global pip installs

## 🔧 Manual Setup

If you prefer manual setup instead of install.sh:

```bash
# Add to ~/.zshrc
source /path/to/dotfiles-ai/shell/.aliases
source /path/to/dotfiles-ai/shell/.exports
source /path/to/dotfiles-ai/shell/.functions

# Global gitignore
cp git/.gitignore_global ~/.gitignore_global
git config --global core.excludesfile ~/.gitignore_global

# VS Code — copy to your project
cp editor/vscode-settings.jsonc .vscode/settings.json
```

## 📄 License

MIT — see [LICENSE](LICENSE).

---

**Built by** [Manoj Kumar Kagitha](https://github.com/kagithamanoj) ⚙️