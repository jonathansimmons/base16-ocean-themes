#!/bin/bash

# Install Base16 Ocean themes for VS Code
# This script symlinks the theme directories to VS Code's extensions folder

set -e

echo "🔗 Installing Base16 Ocean themes for VS Code..."

# VS Code extensions directory
VSCODE_EXT_DIR="$HOME/.vscode/extensions"

# Check if VS Code extensions directory exists
if [ ! -d "$VSCODE_EXT_DIR" ]; then
    echo "❌ VS Code extensions directory not found: $VSCODE_EXT_DIR"
    echo "   Make sure VS Code is installed and has been run at least once."
    exit 1
fi

# Get the current script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"

# Install each theme
themes=("base16-ocean-dark" "base16-ocean-light" "base16-ocean-256")

for theme in "${themes[@]}"; do
    source_dir="$REPO_DIR/extensions/$theme"
    target_dir="$VSCODE_EXT_DIR/jonathansimmons.$theme"
    
    echo "🎨 Installing $theme..."
    
    # Remove existing symlink/directory if it exists
    if [ -e "$target_dir" ] || [ -L "$target_dir" ]; then
        rm -rf "$target_dir"
    fi
    
    # Create symlink
    ln -s "$source_dir" "$target_dir"
    echo "✅ $theme installed"
done

echo ""
echo "🎉 All themes installed successfully!"
echo "📝 Next steps:"
echo "   1. Restart VS Code"
echo "   2. Go to File → Preferences → Color Theme"
echo "   3. Select your preferred Base16 Ocean theme"
echo ""
echo "🎨 Available themes:"
echo "   • Base16 Ocean Dark"
echo "   • Base16 Ocean Light"
echo "   • Base16 Ocean Dark 256"