# 🧩 MakeCode on micro:bit

> Using Microsoft MakeCode with BBC micro:bit v1 and v2 on Linux.

---

## Table of Contents

- [What is MakeCode?](#what-is-makecode)
- [Prerequisites](#prerequisites)
- [Using the Web Editor](#using-the-web-editor)
- [Flash via USB](#flash-via-usb)
- [Using MakeCode Offline (mkc CLI)](#using-makecode-offline-mkc-cli)
- [Writing TypeScript in MakeCode](#writing-typescript-in-makecode)
- [Useful Extensions](#useful-extensions)
- [Differences Between v1 and v2](#differences-between-v1-and-v2)
- [Troubleshooting](#troubleshooting)

---

## What is MakeCode?

Microsoft MakeCode is a browser-based programming environment for micro:bit.
It supports two modes:

- **Blocks** — drag-and-drop visual programming, great for beginners
- **TypeScript** — text-based, same power as JavaScript, good for intermediate users

MakeCode compiles your code to a `.hex` file that you drag onto the micro:bit.

---

## Prerequisites

Make sure you have installed the udev rules from this repository.
MakeCode itself runs in the browser — no installation required for the web editor.

Verify the board mounts correctly when connected:

```bash
ls /media/$USER/MICROBIT
```

If the directory appears, you are ready to go.

---

## Using the Web Editor

Open the MakeCode editor in your browser:

👉 https://makecode.microbit.org

1. Create a **New Project**
2. Write your program in Blocks or TypeScript
3. Click **Download** — a `.hex` file will be saved to your `~/Downloads` folder
4. Copy it to the board (see [Flash via USB](#flash-via-usb))

The editor auto-detects whether you are targeting v1 or v2 based on the project settings.
You can switch the target in **Project Settings → Hardware Version**.

---

## Flash via USB

After downloading the `.hex` file from MakeCode:

```bash
cp ~/Downloads/microbit-*.hex /media/$USER/MICROBIT/
```

The board will reboot automatically and run your program.

You can also set up a shell alias for convenience:

```bash
# Add to ~/.bashrc or ~/.zshrc
alias flash-microbit='cp ~/Downloads/microbit-*.hex /media/$USER/MICROBIT/'
```

Then just run:

```bash
flash-microbit
```

---

## Using MakeCode Offline (mkc CLI)

If you prefer working locally without a browser, Microsoft provides the `mkc` CLI tool.

### Install

```bash
npm install -g makecode
```

### Create a new project

```bash
mkc init my-project
cd my-project
```

### Build

```bash
mkc build
```

This produces a `.hex` file in the `built/` directory.

### Flash

```bash
cp built/binary.hex /media/$USER/MICROBIT/
```

### Edit TypeScript locally

Open `main.ts` in your favourite editor and write MakeCode TypeScript directly:

```typescript
basic.forever(function () {
    basic.showString("Hello!")
    basic.pause(1000)
})
```

---

## Writing TypeScript in MakeCode

MakeCode TypeScript is a subset of TypeScript with a hardware-oriented standard library.

### Basic examples

**Scroll text:**
```typescript
basic.showString("Hello, micro:bit!")
```

**React to button press:**
```typescript
input.onButtonPressed(Button.A, function () {
    basic.showIcon(IconNames.Heart)
})
```

**Show a number:**
```typescript
let count = 0
input.onButtonPressed(Button.A, function () {
    count += 1
    basic.showNumber(count)
})
```

**Use the accelerometer:**
```typescript
basic.forever(function () {
    let x = input.acceleration(Dimension.X)
    basic.showNumber(x)
    basic.pause(200)
})
```

**Play a sound (v2 only):**
```typescript
music.playTone(Note.A, music.beat(BeatFraction.Whole))
```

---

## Useful Extensions

MakeCode supports community extensions. Add them via **Extensions** in the editor.

| Extension | Description |
|---|---|
| `neopixel` | Control NeoPixel / WS2812B LED strips |
| `servo` | Control servo motors via PWM |
| `sonar` | HC-SR04 ultrasonic distance sensor |
| `i2c-joystick` | I2C joystick modules |
| `bluetooth` | BLE support (disables radio) |

To add an extension in the web editor: **Extensions → search by name or paste GitHub URL**.

To add in `mkc`:
```bash
mkc add microbit-pxt-neopixel
```

---

## Differences Between v1 and v2

| Feature | v1 | v2 |
|---|---|---|
| Speaker | ❌ | ✅ `music` module works natively |
| Microphone | ❌ | ✅ `input.soundLevel()` |
| RAM | 16 KB | 128 KB |
| Larger programs | Limited | More headroom |
| `music.play()` | Requires headphones on P0 | Built-in speaker |

In the web editor, MakeCode will warn you if you use a v2-only feature while targeting v1.

---

## Troubleshooting

**`MICROBIT` drive not appearing after connecting?**
Check udev rules are installed. Run:
```bash
lsusb | grep 0d28
ls /media/$USER/
```

**Copied `.hex` but program didn't start?**
Press the reset button on the back of the board.
Make sure you copied the correct file — check that the filename ends in `.hex`.

**`mkc` command not found?**
Make sure npm global bin is on your `$PATH`:
```bash
export PATH="$PATH:$(npm bin -g)"
```
Add this line to your `~/.bashrc` or `~/.zshrc`.

**Web editor doesn't connect to the board via WebUSB?**
WebUSB requires Chrome or Edge. Firefox does not support WebUSB.
Alternatively, use the download + copy method described above — it works in any browser.
