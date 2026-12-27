#include <stdio.h>

#include "garden_volume.h"

void app_main(void)
{
    double litres = gv_bed(2.4, 1.2, 30);

    printf("Raised bed: %.0f litres, %ld bags of 50 litres\n", litres, gv_bags(litres, 50));
    printf("Pot: %.1f litres\n", gv_pot(30, 20, 28));
}
