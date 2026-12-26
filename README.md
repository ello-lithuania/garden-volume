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

Made by [sodybai.lt](https://sodybai.lt/), a Lithuanian shop for home and garden. MIT licence.
