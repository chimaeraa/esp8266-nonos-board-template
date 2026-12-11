# ESP8266 NonOS Starter Template

A minimal starting point for firmware projects using the Espressif ESP8266 NonOS SDK and Xtensa LX106 GCC toolchain. This starter does not contain heater control or assume a particular sensor/driver circuit.

## Before using

1. Identify the exact ESP8266 board/module and its flash size.
2. Read its schematic/datasheet and verify pin functions, boot-strapping pins, ADC input range, and external wiring.
3. Check `Makefile` and the partition table in `user/user_main.c`. They currently assume a 4 MB device and SDK flash map 6 with two OTA slots.
4. Update this README and the firmware configuration to describe your actual hardware. Never assume every ESP8266 board has the same A0 divider or flash layout.
5. Keep credentials and machine-specific paths out of Git.

## Build

Install the ESP8266 NonOS SDK, Xtensa LX106 toolchain, GNU Make, Python 3, and `esptool`. Make sure `xtensa-lx106-elf-gcc` is on `PATH`, then run:

```sh
make SDK_BASE=/path/to/ESP8266_NONOS_SDK
```

For a fresh clone, copy `Makefile.local.example` to `Makefile.local` and edit the paths for your computer:

```sh
cp Makefile.local.example Makefile.local
```

Set `SDK_BASE` to the ESP8266 **NonOS** SDK and `XTENSA` to the matching NonOS compiler prefix (the path before `gcc`, ending in `xtensa-lx106-elf-`). Do not mix in the ESP8266 RTOS SDK or its toolchain. `Makefile.local` is ignored by Git, so personal paths are not published.

The Windows Makefile workflow expects Git Bash/MSYS. Override the SDK path, serial port, and baud rate for your machine:

```sh
make flash SDK_BASE=/d/esp/ESP8266_NONOS_SDK ESPPORT=COM5 ESPBAUD=460800
```

**Review all flash addresses and partition settings before flashing.** The flash target writes SDK boot/init data as well as the application image. A wrong map or SDK can make the board fail to boot.

## Start developing

`user/user_main.c` registers the configured OTA partition table and prints a startup message from `user_init()`. Add application logic there or split it into new files under `user/`. Keep hardware-specific assumptions documented here and test output pins with attached loads disconnected.
