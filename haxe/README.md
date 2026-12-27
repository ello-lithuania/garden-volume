# garden-volume

Soil, compost and mulch volumes for raised beds and pots. No dependencies.

```haxe
import gardenvolume.GardenVolume;

var litres = GardenVolume.bed(2.4, 1.2, 30); // metres, metres, centimetres: 864
var bags = GardenVolume.bags(litres, 50); // 18
```

Inputs that make no sense throw a `haxe.Exception` instead of giving a wrong number.

Source: https://github.com/ello-lithuania/garden-volume

Made by [sodybai.lt](https://sodybai.lt/), a Lithuanian shop for home and garden, including [raised beds](https://sodybai.lt/produkto-kategorija/pakeltos-lysves/) (in Lithuanian). MIT licence.
