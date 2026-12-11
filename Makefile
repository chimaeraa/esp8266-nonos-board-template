# ESP8266 NonOS SDK starter project.
TARGET = esp8266_starter
-include Makefile.local
SDK_BASE ?= $(HOME)/ESP8266_NONOS_SDK
ESPPORT ?= COM5
ESPBAUD ?= 460800
FLASH_SIZE_MAP ?= 6
FLASH_SIZE ?= 4MB-c1
PYTHON ?= python
XTENSA ?= xtensa-lx106-elf-

ifneq ($(FLASH_SIZE_MAP),6)
$(error This starter assumes the 4MB map-6 OTA layout; update the partition table before changing it)
endif

CC = $(XTENSA)gcc
LD = $(XTENSA)gcc
CFLAGS = -mlongcalls -mtext-section-literals -Os -Wall -Werror \
	-Wno-unused-function -Wno-unused-variable -DICACHE_FLASH
INCLUDES = -I$(SDK_BASE)/include -I$(SDK_BASE)/include/json -Iuser
LD_SCRIPT = $(SDK_BASE)/ld/eagle.app.v6.new.2048.ld
LDFLAGS = -nostdlib -mlongcalls -mtext-section-literals -Wl,-EL \
	-Wl,--no-check-sections -Wl,--gc-sections -Wl,-u,call_user_start1 \
	-Wl,-static -T$(LD_SCRIPT) -L$(SDK_BASE)/lib \
	-Wl,--start-group -lc -lm -lgcc -lhal -lphy -lpp -lnet80211 -llwip \
	-lwpa -lcrypto -lmain -ldriver -Wl,--end-group

BUILD_DIR = build
BIN_DIR = bin
SOURCES = $(wildcard user/*.c)
OBJECTS = $(patsubst user/%.c,$(BUILD_DIR)/%.o,$(SOURCES))
APP_BIN = $(BIN_DIR)/$(TARGET).bin

.PHONY: all clean flash erase_flash

all: $(APP_BIN)

$(APP_BIN): $(TARGET).out
	@mkdir -p $(BIN_DIR)
	$(PYTHON) -m esptool --chip esp8266 elf2image --version 2 \
		--flash-mode qio --flash-freq 40m --flash-size $(FLASH_SIZE) \
		--output $@ $<

$(TARGET).out: $(OBJECTS) $(LD_SCRIPT)
	$(LD) $(OBJECTS) $(LDFLAGS) -o $@

$(BUILD_DIR)/%.o: user/%.c user/user_config.h
	@mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR) $(TARGET).out

erase_flash:
	$(PYTHON) -m esptool --chip esp8266 --port $(ESPPORT) erase-flash

flash: all
	$(PYTHON) -m esptool --chip esp8266 --port $(ESPPORT) --baud $(ESPBAUD) \
		write-flash --flash-mode qio --flash-freq 40m --flash-size $(FLASH_SIZE) \
		0x00000 $(SDK_BASE)/bin/boot_v1.7.bin \
		0x3FC000 $(SDK_BASE)/bin/esp_init_data_default_v08.bin \
		0x101000 $(APP_BIN) \
		0x3FE000 $(SDK_BASE)/bin/blank.bin
