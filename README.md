# 🔌 microbit-udev-rules

> udev rules for BBC micro:bit v1 and v2 on Linux — no `sudo` required to flash or communicate.

---

## 📋 Table of Contents

- [Why This Exists](#why-this-exists)
- [Supported Versions](#supported-versions)
- [Quick Install](#quick-install)
- [Manual Install](#manual-install)
- [Compatibility](#compatibility)
- [Repository Structure](#repository-structure)
- [Toolchain Notes](#toolchain-notes)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [License](#license)

---

## Why This Exists

By default, Linux restricts access to USB devices for regular users. Without the correct udev rules, you'll hit `Permission denied` errors when trying to flash firmware, use the serial console, or run MicroPython tools like `mpremote` — unless you prefix every command with `sudo`.

This repository provides ready-to-use udev rules for both micro:bit v1 and v2, so you can work with your board as a normal user.

---

## Supported Versions

| Version | Chip | USB Vendor ID | USB Product ID |
|---------|------|--------------|----------------|
| micro:bit v1 | nRF51822 | `0d28` | `0204` |
| micro:bit v2 | nRF52833 | `0d28` | `0204`, `0206` |

---

## Quick Install

Clone the repository and run the installer:

```bash
git clone https://github.com/user14923929/microbit-udev-rules.git
cd microbit-udev-rules
chmod +x install.sh
./install.sh
```

The script will ask you to choose between:

- **v1 only** — if you exclusively use micro:bit v1
- **v2 only** — if you exclusively use micro:bit v2
- **All versions** *(recommended)* — works with both

After installation, **reconnect your micro:bit** and you're good to go.

> ⚠️ If you were added to the `plugdev` group during installation, you need to **log out and back in** for the change to take effect.

---

## Manual Install

If you prefer to do it yourself:

```bash
# Copy the rules file of your choice
sudo cp rules/combined/49-microbit-all.rules /etc/udev/rules.d/

# Reload udev rules
sudo udevadm control --reload-rules
sudo udevadm trigger

# Add your user to the plugdev group (if not already)
sudo usermod -aG plugdev $USER
```

Then log out and back in, and reconnect the board.

---

## Compatibility

Tested on the following distributions:

| Distribution | Status |
|---|---|
| CachyOS (Arch-based) | ✅ Works |
| Arch Linux | ✅ Works |
| Ubuntu 22.04 / 24.04 | ✅ Works |
| Debian 12 | ✅ Works |
| Fedora 39+ | ✅ Works |
| Linux Mint | ✅ Works |

If you tested on another distro, feel free to open a PR or issue!

---

## Repository Structure

```
microbit-udev-rules/
├── README.md
├── install.sh                          # Interactive installer
├── rules/
│   ├── v1/
│   │   └── 49-microbit-v1.rules       # Rules for micro:bit v1 only
│   ├── v2/
│   │   └── 49-microbit-v2.rules       # Rules for micro:bit v2 only
│   └── combined/
│       └── 49-microbit-all.rules      # Rules for both versions
└── docs/
    ├── micropython.md                  # Notes for MicroPython + mpremote
    ├── codal-cpp.md                    # Notes for C++ / CODAL toolchain
    └── makecode.md                     # Notes for MakeCode
```

---

## Toolchain Notes

### MicroPython

After installing the rules, you can use `mpremote` without `sudo`:

```bash
pip install mpremote
mpremote connect auto repl
```

See [`docs/micropython.md`](docs/micropython.md) for more details.

### C++ / CODAL

Flash your compiled `.hex` file by simply copying it to the board's mount point:

```bash
cp build/MICROBIT.hex /media/$USER/MICROBIT/
```

See [`docs/codal-cpp.md`](docs/codal-cpp.md) for the full build setup.

### MakeCode

MakeCode flashes via the browser by dragging the `.hex` file onto the `MICROBIT` drive. No extra setup needed — just make sure the board mounts correctly, which these rules help with.

---

## Troubleshooting

**Board not showing up as `/dev/ttyACM0`?**
Run `lsusb` and check that `0d28:0204` or `0d28:0206` appears. If not, try a different USB cable (data cable, not charge-only).

**Still getting `Permission denied` after install?**
Make sure you logged out and back in after being added to `plugdev`. You can verify with:
```bash
groups $USER
```

**Rules not loading?**
Try manually reloading:
```bash
sudo udevadm control --reload-rules && sudo udevadm trigger
```

**Fedora / RHEL: `plugdev` group doesn't exist?**
On Fedora, use `dialout` instead:
```bash
sudo usermod -aG dialout $USER
```
And update the `GROUP` field in the `.rules` file accordingly.

---

## Contributing

Contributions are welcome! If you have:
- Rules for a newer micro:bit revision
- Fixes for a specific distro
- Additional toolchain docs

...feel free to open a pull request or an issue.

---

## License

[MIT](LICENSE)