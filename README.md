# Base16 Ocean Themes

A collection of authentic Base16 Ocean color themes for Visual Studio Code and Cursor, featuring dark, light, and 256-color variants.

![Base16 Ocean Themes](./screenshots/preview.png)

## 🎨 Available Themes

### 🌙 Base16 Ocean Dark
- **Extension**: `jonathansimmons.base16-ocean-dark`
- **Type**: Dark theme
- **Description**: Authentic Base16 Ocean dark theme with corrected terminal colors and extended workbench styling

### ☀️ Base16 Ocean Light  
- **Extension**: `jonathansimmons.base16-ocean-light`
- **Type**: Light theme
- **Description**: Base16 Ocean light variant with inverted color relationships for comfortable daytime coding

### 🎯 Base16 Ocean Dark 256
- **Extension**: `jonathansimmons.base16-ocean-256`
- **Type**: Dark theme (256-color optimized)
- **Description**: 256-color terminal optimized version of the Base16 Ocean dark theme

## 🚀 Quick Installation

### Automated Installation

**For Cursor:**
```bash
./scripts/install-cursor.sh
```

**For VS Code:**
```bash
./scripts/install-vscode.sh
```

### Manual Installation

**For Cursor:**
1. Copy extension folders to `~/.cursor/extensions/`:
   ```bash
   cp -r extensions/base16-ocean-dark ~/.cursor/extensions/jonathansimmons.base16-ocean-dark
   ```
2. Restart Cursor and select theme from Command Palette

**For VS Code:**
1. Copy extension folders to `~/.vscode/extensions/`:
   ```bash
   cp -r extensions/base16-ocean-dark ~/.vscode/extensions/jonathansimmons.base16-ocean-dark
   ```
2. Restart VS Code and select theme from Preferences

## 🎨 Color Palette

Base16 Ocean uses a carefully crafted 16-color palette:

| Color | Hex | Usage |
|-------|-----|-------|
| **base00** | `#2b303b` | Default Background |
| **base01** | `#343d46` | Lighter Background |
| **base02** | `#4f5b66` | Selection Background |
| **base03** | `#65737e` | Comments, Invisibles |
| **base04** | `#a7adba` | Dark Foreground |
| **base05** | `#c0c5ce` | Default Foreground |
| **base06** | `#dfe1e8` | Light Foreground |
| **base07** | `#eff1f5` | Light Background |
| **base08** | `#bf616a` | Variables, XML Tags, Markup Link Text |
| **base09** | `#d08770` | Integers, Boolean, Constants |
| **base0A** | `#ebcb8b` | Classes, Markup Bold, Search Text |
| **base0B** | `#a3be8c` | Strings, Inherited Class, Markup Code |
| **base0C** | `#96b5b4` | Support, Regular Expressions |
| **base0D** | `#8fa1b3` | Functions, Methods, Attribute IDs |
| **base0E** | `#b48ead` | Keywords, Storage, Selector |
| **base0F** | `#ab7967` | Deprecated, Opening/Closing Embedded |

## 🔧 What's Fixed/Enhanced

This collection improves upon existing Base16 Ocean themes by:

- ✅ **Corrected Terminal Colors**: Fixed terminal ANSI colors to use authentic Base16 Ocean palette instead of One Dark Pro colors
- ✅ **True Base16 Compliance**: All colors follow the official Base16 Ocean specification
- ✅ **Enhanced Workbench**: Extended styling for modern VS Code/Cursor UI elements
- ✅ **Multiple Variants**: Dark, light, and 256-color optimized versions
- ✅ **Consistent Theming**: Unified color application across all UI elements

## 📸 Screenshots

### Dark Theme
![Ocean Dark](./screenshots/dark-theme.png)

### Light Theme  
![Ocean Light](./screenshots/light-theme.png)

### Terminal Colors
![Terminal Colors](./screenshots/terminal-colors.png)

## 🏗️ Development

### Repository Structure
```
base16-ocean-themes/
├── extensions/                    # Ready-to-publish extensions
│   ├── base16-ocean-dark/        # Dark theme extension
│   ├── base16-ocean-light/       # Light theme extension
│   └── base16-ocean-256/         # 256-color theme extension
├── reference/
│   └── terminal-themes/          # Original terminal themes
├── scripts/                      # Installation and build scripts
├── screenshots/                  # Theme preview images
└── README.md
```

### Building Extensions
```bash
# Build all themes as .vsix packages
./scripts/build-all.sh

# Packages will be created in ./dist/
```

Each extension contains:
- `package.json` - Extension manifest
- `themes/*.json` - Theme definition files
- `images/` - Icons and screenshots

## 🙏 Credits & Attribution

### Original Creators
- **Base16 Color Scheme**: Created by [Chris Kempson](https://github.com/chriskempson/base16)
- **Base16 Ocean**: Part of the official Base16 color scheme collection
- **Ocean Dark Extended Theme**: Originally created by [Kleber Silva](https://github.com/kleber-swf) ([vscode-ocean-dark-extended-theme](https://github.com/kleber-swf/vscode-ocean-dark-extended-theme))

### This Implementation
- **Enhanced by**: Jonathan Simmons
- **Improvements**: Terminal color corrections, light theme creation, Base16 compliance validation
- **Repository**: [jonathansimmons/base16-ocean-themes](https://github.com/jonathansimmons/base16-ocean-themes)

## 📄 License

This project maintains the same license as the original Ocean Dark Extended theme.

### MIT License

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

## 🤝 Contributing

1. Fork this repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 🐛 Issues

If you find any issues or have suggestions for improvements, please [open an issue](https://github.com/jonathansimmons/base16-ocean-themes/issues).

---

**Enjoy coding with the beautiful Base16 Ocean color palette! 🌊**