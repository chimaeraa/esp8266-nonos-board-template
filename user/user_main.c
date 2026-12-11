#include "user_config.h"
#include "osapi.h"
#include "os_type.h"
#include "user_interface.h"

#define OTA_PARTITION_SIZE 0xE0000

static const partition_item_t part_table[] = {
    {SYSTEM_PARTITION_BOOTLOADER, 0x000000, 0x001000},
    {SYSTEM_PARTITION_OTA_1, 0x001000, OTA_PARTITION_SIZE},
    {SYSTEM_PARTITION_OTA_2, 0x101000, OTA_PARTITION_SIZE},
    {SYSTEM_PARTITION_RF_CAL, 0x3FB000, 0x001000},
    {SYSTEM_PARTITION_PHY_DATA, 0x3FC000, 0x001000},
    {SYSTEM_PARTITION_SYSTEM_PARAMETER, 0x3FD000, 0x003000},
};

void ICACHE_FLASH_ATTR user_pre_init(void)
{
    if (!system_partition_table_regist(
            part_table,
            sizeof(part_table) / sizeof(part_table[0]),
            SPI_FLASH_SIZE_MAP)) {
        os_printf("Partition table registration failed\n");
        while (1) {}
    }
}

void ICACHE_FLASH_ATTR user_init(void)
{
    uart_div_modify(0, UART_CLK_FREQ / 115200);
    os_printf("\nESP8266 NonOS starter running\n");
}
