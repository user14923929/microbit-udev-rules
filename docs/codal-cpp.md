# ⚙️ C++ / CODAL on micro:bit

> Building and flashing C++ firmware using the CODAL framework on Linux.

---

## Table of Contents

- [What is CODAL?](#what-is-codal)
- [Prerequisites](#prerequisites)
- [Install the Toolchain](#install-the-toolchain)
- [Create a Project](#create-a-project)
- [Build and Flash](#build-and-flash)
- [Project Structure](#project-structure)
- [Basic Code Examples](#basic-code-examples)
- [Differences Between v1 and v2](#differences-between-v1-and-v2)
- [Troubleshooting](#troubleshooting)

---

## What is CODAL?

CODAL (Component Oriented Device Abstraction Layer) is the C++ runtime that powers the BBC micro:bit.
It provides a high-level API for hardware peripherals: LEDs, buttons, radio, I2C, SPI, serial, and more.

- **micro:bit v1** uses `microbit-v1` (based on `nRF51822`)
- **micro:bit v2** uses `microbit-v2` (based on `nRF52833`)

Both share a very similar API, but v2 adds support for the speaker, microphone, and more RAM.

---

## Prerequisites

Make sure you have the udev rules installed from this repository.
Verify your user is in the `plugdev` group:

```bash
groups $USER
```

---

## Install the Toolchain

### 1. ARM GCC Toolchain

```bash
# Arch / CachyOS
sudo pacman -S arm-none-eabi-gcc arm-none-eabi-newlib

# Ubuntu / Debian
sudo apt install gcc-arm-none-eabi binutils-arm-none-eabi

# Fedora
sudo dnf install arm-none-eabi-gcc arm-none-eabi-newlib
```

Verify:
```bash
arm-none-eabi-gcc --version
```

### 2. CMake and Python

```bash
# Arch / CachyOS
sudo pacman -S cmake python

# Ubuntu / Debian
sudo apt install cmake python3 python3-pip

# Fedora
sudo dnf install cmake python3
```

### 3. ninja (optional but faster builds)

```bash
sudo pacman -S ninja      # Arch / CachyOS
sudo apt install ninja-build  # Ubuntu / Debian
sudo dnf install ninja-build  # Fedora
```

---

## Create a Project

The easiest way to start is with the official `microbit-v2-samples` template:

```bash
git clone https://github.com/lancaster-university/microbit-v2-samples
cd microbit-v2-samples
```

For v1, use:
```bash
git clone https://github.com/lancaster-university/microbit-samples
cd microbit-samples
```

### Install Python dependencies

```bash
pip install -r requirements.txt
```

---

## Build and Flash

### Build

```bash
python build.py
```

This will:
1. Download CODAL and all dependencies automatically
2. Compile the project
3. Produce `MICROBIT.hex` in the `build/` directory

### Flash

Connect your micro:bit via USB. It will appear as a drive called `MICROBIT`.
Copy the firmware:

```bash
cp build/MICROBIT.hex /media/$USER/MICROBIT/
```

The board reboots automatically and starts running your code.

---

## Project Structure

```
microbit-v2-samples/
├── build/
│   └── MICROBIT.hex        # Compiled firmware — flash this
├── source/
│   └── main.cpp            # Your code goes here
├── codal.json              # CODAL project config
├── build.py                # Build script
└── requirements.txt
```

You only need to edit `source/main.cpp` for simple projects.

---

## Basic Code Examples

### Blink "Hello" on the LED matrix

```cpp
#include "MicroBit.h"

MicroBit uBit;

int main() {
    uBit.init();

    while (true) {
        uBit.display.scroll("Hello!");
        uBit.sleep(1000);
    }
}
```

### Read a button press

```cpp
#include "MicroBit.h"

MicroBit uBit;

int main() {
    uBit.init();

    while (true) {
        if (uBit.buttonA.isPressed()) {
            uBit.display.print("A");
        } else {
            uBit.display.clear();
        }
        uBit.sleep(100);
    }
}
```

### Play a tone (v2 only — built-in speaker)

```cpp
#include "MicroBit.h"

MicroBit uBit;

int main() {
    uBit.init();
    uBit.audio.setVolume(128);

    while (true) {
        uBit.audio.playTone(440, 500);  // 440 Hz for 500ms
        uBit.sleep(600);
    }
}
```

---

## Differences Between v1 and v2

| Feature | v1 | v2 |
|---|---|---|
| Chip | nRF51822 | nRF52833 |
| RAM | 16 KB | 128 KB |
| Flash | 256 KB | 512 KB |
| Speaker API | ❌ | `uBit.audio` |
| Microphone API | ❌ | `uBit.microphone` |
| Repository | `microbit-samples` | `microbit-v2-samples` |
| Floating point | Software | Hardware FPU |

The C++ API is mostly compatible between versions — most code targeting v1 will compile for v2 with no changes.

---

## Troubleshooting

**`arm-none-eabi-gcc` not found during build?**
Make sure it's installed and on your `$PATH`:
```bash
which arm-none-eabi-gcc
```

**Build fails with Python errors?**
Make sure you installed the Python dependencies:
```bash
pip install -r requirements.txt
```

**`MICROBIT` drive not appearing?**
Check `lsusb` for `0d28:0204` or `0d28:0206`. Try a different USB cable.

**Firmware copied but board not responding?**
Press the reset button on the back of the board.
If the orange LED flashes rapidly, the firmware failed to load — check that you flashed the correct `.hex` (v1 hex on v2 board will not work).
