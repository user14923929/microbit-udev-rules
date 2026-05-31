#!/bin/bash
set -e

DEST="/etc/udev/rules.d/"

echo "==============================="
echo "  micro:bit udev rules installer"
echo "==============================="
echo ""
echo "Select micro:bit version:"
echo "  1) micro:bit v1 only"
echo "  2) micro:bit v2 only"
echo "  3) All versions (recommended)"
echo ""
read -rp "Your choice [1/2/3]: " choice

case "$choice" in
    1)
        RULES_FILE="rules/v1/49-microbit-v1.rules"
        LABEL="micro:bit v1"
        ;;
    2)
        RULES_FILE="rules/v2/49-microbit-v2.rules"
        LABEL="micro:bit v2"
        ;;
    3)
        RULES_FILE="rules/combined/49-microbit-all.rules"
        LABEL="All versions"
        ;;
    *)
        echo "Invalid choice. Exiting."
        exit 1
        ;;
esac

echo ""
echo "Installing rules for: $LABEL"
echo "File: $RULES_FILE -> $DEST"
echo ""

sudo cp "$RULES_FILE" "$DEST"
sudo udevadm control --reload-rules
sudo udevadm trigger

# Add user to plugdev if not already in the group
if ! groups "$USER" | grep -q plugdev; then
    sudo usermod -aG plugdev "$USER"
    echo "⚠  Added $USER to plugdev group. Please log out and back in."
fi

echo "✓ Done! Reconnect your micro:bit."