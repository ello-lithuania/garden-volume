# garden-volume

A small offline command line tool that works out how much soil, compost, mulch or gravel a bed or pot takes.

```
$ garden-volume bed 2.4 1.2 30 --bag 50
864 litres (0.86 m3)
18 bags of 50 litres
$ garden-volume covers 1000 5
20.00 m2
```

- `bed LENGTH WIDTH DEPTH`: metres, metres, centimetres.
- `round DIAMETER DEPTH`: metres, centimetres.
- `pot TOP BOTTOM HEIGHT`: inner sizes in centimetres.
- `covers LITRES DEPTH`: the area a volume covers at a depth in centimetres.
- `--quantity` for several equal beds or pots, `--extra` adds a percentage for settling, `--bag` counts bags, `--json` is for scripts.

## Install

From source: `pip install .` (Python 3.9 or newer, no dependencies). A snap recipe is in `snap/`.

## R package

```r
install.packages("gardenvolume", repos = c("https://ello-lithuania.r-universe.dev", "https://cloud.r-project.org"))
library(gardenvolume)
litres <- bed_volume(2.4, 1.2, 30)   # 864 litres
bags_needed(litres, 50)               # 18 bags
pot_volume(30, 20, 28)                # litres in one pot
```

## D library

The same calculations for D programs: `dub add garden-volume`.

```d
import garden_volume;
import std.stdio;

void main()
{
    immutable litres = bed(2.4, 1.2, 30); // metres, metres, centimetres
    writefln("%.0f litres, %d bags of 50 litres", litres, bags(litres, 50));
}
```

## Rust library

The same calculations for Rust programs are in [`rust/`](rust/).

## Java library

The same calculations for Java programs are in [`java/`](java/).

## Windows program

`choco install garden-volume` once the package is approved, or the zip from the [releases](https://github.com/ello-lithuania/garden-volume/releases). The source is in [`chocolatey/`](chocolatey/).

Made by [sodybai.lt](https://sodybai.lt/), a Lithuanian shop for home and garden. MIT licence.
