# ESP8266 NonOS Starter

A minimal ESP8266 NonOS firmware that prints one message. It targets a 4 MB ESP8266 using flash map 6. Check your board's flash size before using it.

## Set up and build

Install the ESP8266 NonOS SDK, Xtensa LX106 GCC, GNU Make, Python 3, and esptool. Copy `Makefile.local.example` to `Makefile.local`, then set the SDK, compiler-prefix, and Python paths. `Makefile.local` is ignored by Git.

```sh
cp Makefile.local.example Makefile.local
make
```

Run Make from Git Bash/MSYS on Windows. The image is generated with the SDK's `gen_appbin.py` as a `user1` image.
The old SDK script may print `SyntaxWarning` messages; these alone do not mean the build failed.

## Flash after a full erase

The flash map and table must stay together:

| Image/data | Address |
| --- | --- |
| `boot_v1.7.bin` | `0x00000` |
| `user1` application | `0x001000` |
| `blank.bin` | `0x0FE000` |
| `esp_init_data_default_v08.bin` | `0x3FC000` |
| `blank.bin` | `0x3FE000` |
| `user2` OTA slot (reserved) | `0x101000` |

```sh
make erase_flash ESPPORT=COM5
make flash ESPPORT=COM5
```

`erase_flash` erases the whole chip. `flash` rebuilds and writes the bootloader, application, SDK init data, and blank sectors.

## Serial startup

The application message is sent at 115200 baud. ROM boot text uses 74880 baud. Some serial monitors toggle DTR/RTS when opened and can put the ESP8266 into UART download mode; disable auto-reset or DTR/RTS if that happens. A `boot mode:(1,...)` message means the app did not start.

Use GitHub's **Use this template** button to create a project from this repository.
