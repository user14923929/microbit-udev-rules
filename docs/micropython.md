# 🐍 MicroPython on micro:bit

> Using MicroPython with BBC micro:bit v1 and v2 on Linux.

---

## Table of Contents

- [Prerequisites](#prerequisites)
- [Flash MicroPython Firmware](#flash-micropython-firmware)
- [Using mpremote](#using-mpremote)
- [Using Thonny IDE](#using-thonny-ide)
- [Using mu-editor](#using-mu-editor)
- [Differences Between v1 and v2](#differences-between-v1-and-v2)
- [Useful mpremote Commands](#useful-mpremote-commands)
- [Troubleshooting](#troubleshooting)

---

## Prerequisites

Make sure you have installed the udev rules from this repository before proceeding.
Verify your user is in the `plugdev` group:

```bash
groups $USER
```

If `plugdev` is missing, run the installer again or add manually:

```bash
sudo usermod -aG plugdev $USER
# Then log out and back in
```

---

## Flash MicroPython Firmware

Before using MicroPython, you need to flash the MicroPython firmware onto the board.

1. Download the latest firmware from the official site:
   - **v1**: https://microbit.org/get-started/user-guide/python-editor/
   - **v2**: same page, make sure to pick the correct version

2. Connect your micro:bit via USB. It will appear as a USB drive called `MICROBIT`.

3. Copy the `.hex` file onto the drive:

```bash
cp microbit-micropython-v*.hex /media/$USER/MICROBIT/
```

4. The board will reboot automatically. The `MICROBIT` drive will reappear when done.

---

## Using mpremote

`mpremote` is the official MicroPython remote control tool — the recommended way to interact with micro:bit from the terminal.

### Install

```bash
pip install mpremote
```

### Connect to REPL

```bash
mpremote connect auto repl
```

Press `Ctrl+X` to exit the REPL.

### Run a script directly

```bash
mpremote connect auto run my_script.py
```

### Copy a file to the board

```bash
mpremote connect auto fs cp my_script.py :my_script.py
```

### List files on the board

```bash
mpremote connect auto fs ls
```

### Remove a file from the board

```bash
mpremote connect auto fs rm :my_script.py
```

---

## Using Thonny IDE

Thonny has built-in support for MicroPython on micro:bit.

### Install

```bash
pip install thonny
# or via your package manager:
sudo pacman -S thonny       # Arch / CachyOS
sudo apt install thonny     # Ubuntu / Debian
sudo dnf install thonny     # Fedora
```

### Setup

1. Open Thonny
2. Go to **Tools → Options → Interpreter**
3. Select **MicroPython (BBC micro:bit)**
4. Choose the correct port (usually `/dev/ttyACM0`)
5. Click OK

You can now write and run scripts directly on the board from the Thonny editor.

---

## Using mu-editor

mu-editor is a beginner-friendly editor with micro:bit support.

### Install

```bash
pip install mu-editor
mu-editor
```

Select **BBC micro:bit** mode on first launch.

---

## Differences Between v1 and v2

| Feature | v1 | v2 |
|---|---|---|
| RAM | 16 KB | 128 KB |
| Flash | 256 KB | 512 KB |
| Speaker | ❌ | ✅ Built-in |
| Microphone | ❌ | ✅ Built-in |
| MicroPython build | `microbit-v1` | `microbit-v2` |
| `audio` module | Limited | Full support |
| `microphone` module | ❌ | ✅ |

Always flash the firmware that matches your board version.

---

## Useful mpremote Commands

| Command | Description |
|---|---|
| `mpremote connect auto repl` | Open interactive REPL |
| `mpremote connect auto run script.py` | Run script without saving |
| `mpremote connect auto fs cp file.py :file.py` | Upload file to board |
| `mpremote connect auto fs ls` | List files on board |
| `mpremote connect auto fs rm :file.py` | Delete file from board |
| `mpremote connect auto reset` | Soft reset the board |

---

## Troubleshooting

**`/dev/ttyACM0` not found?**
Check that the board is connected and recognized:
```bash
lsusb | grep 0d28
dmesg | tail -20
```

**`Permission denied` on `/dev/ttyACM0`?**
Make sure udev rules are installed and you are in the `plugdev` group.
Log out and back in after adding yourself to the group.

**`mpremote` can't find the board?**
Try specifying the port manually:
```bash
mpremote connect /dev/ttyACM0 repl
```

**Board crashes or freezes after flashing?**
Hold the reset button on the back of the board for 3 seconds to enter bootloader mode,
then re-flash the firmware.
