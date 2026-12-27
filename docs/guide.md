# Beds and pots

Lengths of beds are in metres and depths are in centimetres, because that is how most people measure them. Pot sizes are all in centimetres. One cubic metre is 1000 litres.

## Rectangular bed

`litres = length (m) x width (m) x depth (cm) x 10`

A raised bed of 2.4 by 1.2 m filled 30 cm deep:

```
$ garden-volume bed 2.4 1.2 30
864 litres (0.86 m3)
```

Measure the inside of the frame. Boards 4 cm thick take 8 cm off both the length and the width, so the same bed measured inside is smaller:

```
$ garden-volume bed 2.32 1.12 30
780 litres (0.78 m3)
```

## Round bed

`litres = pi x (diameter / 2)^2 x depth (cm) x 10`, with the diameter in metres.

Mulch 5 cm deep around a tree, in a circle 1.5 m across:

```
$ garden-volume round 1.5 5
88 litres (0.09 m3)
```

The trunk is not subtracted.

## Round pot

Most pots are narrower at the bottom, so the tool uses the volume of a cut cone:

`litres = pi x height / 3 x (a^2 + a x b + b^2) / 1000`

where `a` and `b` are half of the top and bottom diameters in centimetres. Six pots, 30 cm at the top, 22 cm at the bottom and 28 cm high, filled from 40 litre bags:

```
$ garden-volume pot 30 22 28 --quantity 6 --bag 40
90 litres (0.09 m3)
3 bags of 40 litres
```

For a straight pot give the same number for the top and the bottom.

## Settling

Fresh mixes sink after watering. `--extra` adds a percentage. How much to add depends on the material, so the tool has no default. With 10 percent:

```
$ garden-volume bed 2.4 1.2 30 --extra 10 --bag 50
950 litres (0.95 m3)
20 bags of 50 litres
```

## How far does a delivery go?

`covers` turns the question around. One cubic metre (1000 litres) spread 5 cm deep:

```
$ garden-volume covers 1000 5
20.00 m2
```

## Common questions

**Why is the number of bags rounded up?** You cannot buy part of a bag.

**Can I get the weight?** No. The weight of a litre of soil changes a lot with moisture and mix, so look for it on the bag or ask the seller.

**How do I use the result in a script?** Add `--json`:

```
$ garden-volume bed 2.4 1.2 30 --bag 50 --json
{"litres": 863.9999999999999, "cubic_metres": 0.8639999999999999, "bags": 18}
```
