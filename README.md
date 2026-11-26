# oneko-macos

A native macOS port of the classic 1989 `oneko` desktop pet.

Written in Swift using AppKit. The cat follows your mouse cursor across the screen, sits and scratches its ears when idle, and goes to sleep when you're away.

Clicks pass completely through it (`ignoresMouseEvents = true`), so it won't steal focus or mess with typing, clicking, or tiling window managers like AeroSpace.

## Why

The original oneko requires X11/XQuartz and ancient C libs that are annoying to get running on modern Apple Silicon Macs. I wanted a standalone, native version with zero dependencies that can be compiled in one command.

## Features

- Follows the mouse cursor around the screen
- Idle states: sits, scratches, sleeps (with Zzz), wakes up when mouse moves
- Fully click-through (transparent borderless overlay)
- Hidden from Dock and Cmd+Tab switcher
- Zero external libraries or assets (sprites are embedded directly in code)

## Build & Run

Requires macOS with Command Line Tools (Swift is included by default).

```bash
# compile
swiftc -O oneko.swift -o oneko

# run in background
./oneko &

# to quit
killall oneko
```

There is also a `Makefile` if you prefer:
```bash
make
./oneko &
```

## How it works

- **Sprites**: Stored as 16x16 pixel string patterns directly in `oneko.swift` and rendered into `NSImage` instances at launch.
- **Window**: A borderless, transparent `NSWindow` set to `.floating` level with `.accessory` activation policy so it stays out of the Dock.
- **Tracking**: A timer runs at ~8 FPS, checks `NSEvent.mouseLocation`, and updates the window's position and animation frames based on distance and idle time.

## License

MIT
