# garden-volume for GNU Octave

Calculate how many litres of soil, compost or mulch a rectangular bed, a round bed or a tapered pot needs, how many bags to buy and what area an amount covers.

```octave
pkg install https://github.com/ello-lithuania/garden-volume/raw/main/octave/dist/garden-volume-1.0.0.tar.gz
pkg load garden-volume

litres = bed_volume (2.4, 1.2, 30)   # 864
bags_needed (litres, 50)              # 18 bags
pot_volume (30, 20, 28)               # litres in one pot
```

`help bed_volume` and the other function names explain the arguments. Vectors work wherever they make sense.

Works with Octave 7.1 and newer. Tests: `cd octave; run_tests` (installs the packaged file first).

Made for [sodybai.lt](https://sodybai.lt/), a Lithuanian garden shop.
