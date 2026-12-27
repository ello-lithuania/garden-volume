# garden-volume for Java

Litres of soil, compost or mulch for garden beds and pots, and the number of bags to buy. No dependencies. Java 11 or newer.

```xml
<dependency>
  <groupId>io.github.ello-lithuania</groupId>
  <artifactId>garden-volume</artifactId>
  <version>1.0.0</version>
</dependency>
```

```java
import lt.sodybai.gardenvolume.GardenVolume;

double litres = GardenVolume.bed(2.4, 1.2, 30); // metres, metres, centimetres
long bags = GardenVolume.bags(litres, 50);       // 18 bags of 50 litres
```

Impossible values throw an `IllegalArgumentException`. Run the tests with `mvn verify`.

Made by [sodybai.lt](https://sodybai.lt/). MIT licence.
