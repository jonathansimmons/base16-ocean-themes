#!/bin/bash

# Install Base16 Ocean themes for Cursor
# This script symlinks the theme directories to Cursor's extensions folder

set -e

echo "🔗 Installing Base16 Ocean themes for Cursor..."

# Cursor extensions directory
CURSOR_EXT_DIR="$HOME/.cursor/extensions"

# Check if Cursor extensions directory exists
if [ ! -d "$CURSOR_EXT_DIR" ]; then
    echo "📁 Creating Cursor extensions directory..."
    mkdir -p "$CURSOR_EXT_DIR"
fi

# Get the current script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"

# Install each theme
themes=("base16-ocean-dark" "base16-ocean-light" "base16-ocean-256")

for theme in "${themes[@]}"; do
    source_dir="$REPO_DIR/extensions/$theme"
    target_dir="$CURSOR_EXT_DIR/jonathansimmons.$theme"
    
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
echo "   1. Restart Cursor"
echo "   2. Open Command Palette (Cmd+Shift+P / Ctrl+Shift+P)"
echo "   3. Type 'Preferences: Color Theme'"
echo "   4. Select your preferred Base16 Ocean theme"
echo ""
echo "🎨 Available themes:"
echo "   • Base16 Ocean Dark"
echo "   • Base16 Ocean Light"  
echo "   • Base16 Ocean Dark 256"