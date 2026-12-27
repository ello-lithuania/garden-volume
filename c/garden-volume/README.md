# garden-volume for C

Work out how much soil, compost or mulch a bed or pot holds. Useful in irrigation and plant monitoring projects, where the amount of water depends on the volume of the substrate.

One header and one source file, C99, no memory allocation and no dependencies besides `math.h`.

## Install

```sh
idf.py add-dependency "ello-lithuania/garden-volume^1.0.0"
```

Outside ESP-IDF, add `garden_volume.c` and `include/garden_volume.h` to your project, or use the CMake file.

## Example

```c
#include <stdio.h>
#include "garden_volume.h"

double litres = gv_bed(2.4, 1.2, 30);

printf("Raised bed: %.0f litres, %ld bags of 50 litres\n", litres, gv_bags(litres, 50));
printf("Pot: %.1f litres\n", gv_pot(30, 20, 28));
```

A complete ESP-IDF project is in `examples/basic`. All functions are described in [the header](include/garden_volume.h).

## Licence

Made by [sodybai.lt](https://sodybai.lt/), a Lithuanian shop for home and garden, including [raised beds](https://sodybai.lt/produkto-kategorija/pakeltos-lysves/) (in Lithuanian). MIT licence.
