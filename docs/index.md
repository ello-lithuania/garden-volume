# garden-volume

`garden-volume` works out how many litres of soil, compost, mulch or gravel a bed or a pot takes, and how many bags that is. It is a small offline command line tool and Python library with no dependencies.

```
$ garden-volume bed 2.4 1.2 30 --bag 50
864 litres (0.86 m3)
18 bags of 50 litres
```

## Install

You need Python 3.9 or newer.

```
git clone https://github.com/ello-lithuania/garden-volume
cd garden-volume
pip install .
```

## Where to go next

- [Beds and pots](guide.md) explains the formulas and shows a worked example for every shape.
- [Python library](library.md) lists the functions.

The project is free software under the MIT licence. It is maintained by [sodybai.lt](https://sodybai.lt/), a Lithuanian shop for home and garden. Report mistakes in the [issue tracker](https://github.com/ello-lithuania/garden-volume/issues).
