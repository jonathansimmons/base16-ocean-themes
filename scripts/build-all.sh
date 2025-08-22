#!/bin/bash

# Build all Base16 Ocean themes for VS Code/Cursor
# Requires 'vsce' to be installed: npm install -g vsce

set -e

echo "🏗️  Building all Base16 Ocean themes..."

# Check if vsce is installed
if ! command -v vsce &> /dev/null; then
    echo "❌ Error: vsce is not installed. Install it with: npm install -g vsce"
    exit 1
fi

# Create dist directory
mkdir -p dist

# Build each theme
themes=("base16-ocean-dark" "base16-ocean-light" "base16-ocean-256")

for theme in "${themes[@]}"; do
    echo "📦 Building $theme..."
    cd "extensions/$theme"
    
    # Package the extension
    vsce package --out "../../dist/$theme.vsix"
    
    echo "✅ $theme built successfully"
    cd "../.."
done

echo "🎉 All themes built successfully!"
echo "📁 Extensions saved to: ./dist/"
ls -la dist/