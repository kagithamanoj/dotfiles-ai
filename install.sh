#!/bin/bash
# ═══════════════════════════════════════════════════════════════════════════════
# dotfiles-ai installer
# Usage: ./install.sh
# ═══════════════════════════════════════════════════════════════════════════════

set -e

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
echo "🚀 Installing dotfiles-ai from $DOTFILES_DIR"

# ── Shell Configuration ──────────────────────────────────────────────────────
ZSHRC="$HOME/.zshrc"

add_to_zshrc() {
    local line="$1"
    if ! grep -qF "$line" "$ZSHRC" 2>/dev/null; then
        echo "$line" >> "$ZSHRC"
        echo "  ✅ Added: $line"
    else
        echo "  ⏭️  Already present: $line"
    fi
}

echo ""
echo "📝 Configuring shell..."
add_to_zshrc "# AI/ML Development Config (dotfiles-ai)"
add_to_zshrc "source $DOTFILES_DIR/shell/.aliases"
add_to_zshrc "source $DOTFILES_DIR/shell/.exports"
add_to_zshrc "source $DOTFILES_DIR/shell/.functions"

# ── Git Configuration ────────────────────────────────────────────────────────
echo ""
echo "📝 Setting up global gitignore..."
cp "$DOTFILES_DIR/git/.gitignore_global" "$HOME/.gitignore_global"
git config --global core.excludesfile "$HOME/.gitignore_global"
echo "  ✅ Global gitignore installed"

# ── VS Code ─────────────────────────────────────────────────────────────────
echo ""
echo "📝 VS Code extensions available in: $DOTFILES_DIR/editor/extensions.jsonc"
echo "  Install manually or copy to your project's .vscode/extensions.json"

# ── Secret Template ──────────────────────────────────────────────────────────
if [[ ! -f "$HOME/.env.local" ]]; then
    echo ""
    echo "📝 Creating ~/.env.local template for API keys..."
    cat > "$HOME/.env.local" << 'EOF'
# AI/ML API Keys — fill these in
# NEVER commit this file!
OPENAI_API_KEY=
ANTHROPIC_API_KEY=
TAVILY_API_KEY=
HF_TOKEN=
EOF
    echo "  ✅ Created ~/.env.local — add your API keys there"
else
    echo ""
    echo "  ⏭️  ~/.env.local already exists"
fi

echo ""
echo "═══════════════════════════════════════════════════════════════"
echo "✅ Installation complete!"
echo ""
echo "Next steps:"
echo "  1. Restart your terminal or run: source ~/.zshrc"
echo "  2. Add API keys: edit ~/.env.local"
echo "  3. Load keys:     load-secrets"
echo "  4. Check keys:    check-keys"
echo "═══════════════════════════════════════════════════════════════"
