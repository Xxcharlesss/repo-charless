
#!/bin/sh

# Linux Hole - Fastfetch installer

SOURCE_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
TARGET_DIR="$HOME/.config/fastfetch"

echo "Installing Linux Hole Fastfetch..."

# Check Fastfetch
if ! command -v fastfetch >/dev/null 2>&1; then
    echo "Error: Fastfetch is not installed."
    echo "Install it first with: sudo xbps-install -S fastfetch"
    exit 1
fi

# Create configuration directory
mkdir -p "$TARGET_DIR" || exit 1

# Backup existing configuration
if [ -f "$TARGET_DIR/config.jsonc" ]; then
    cp "$TARGET_DIR/config.jsonc" "$TARGET_DIR/config.jsonc.backup"
fi

# Install ASCII logo
cp "$SOURCE_DIR/linux-hole.txt" "$TARGET_DIR/linux-hole.txt" || exit 1

# Install portable configuration
sed "s|@HOME@|$HOME|g" \
    "$SOURCE_DIR/config.jsonc" > "$TARGET_DIR/config.jsonc" || exit 1

echo "Linux Hole Fastfetch installed!"
echo "Run: fastfetch"

