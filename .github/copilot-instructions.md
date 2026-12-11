Read `README.md` before changing firmware.

- This is ESP8266 NonOS, not ESP-IDF or ESP8266 RTOS.
- Confirm board and flash details before changing pins or partitions.
- Keep user1 at `0x1000` and preserve the map-6 layout unless the hardware changes.
- Keep credentials and machine-specific paths out of Git.
- Build with `make`; never claim a hardware test unless it was performed.
