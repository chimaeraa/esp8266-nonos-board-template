Read `README.md` before changing firmware. This is an ESP8266 NonOS SDK project, not an ESP-IDF project.

- Do not assume board model, pinout, ADC scaling, flash size, partition layout, or peripheral wiring. Ask for the exact board and circuit details if they are missing.
- Update the hardware documentation whenever firmware-specific hardware assumptions change.
- Never add real Wi-Fi credentials, serial identifiers, or machine-specific toolchain paths to tracked files.
- Preserve the ESP8266 NonOS build and test output pins with attached loads disconnected.
- Build with the repository Makefile when the SDK/toolchain are available, and report when they are not.
