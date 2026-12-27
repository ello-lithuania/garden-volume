# gardenvolume

Soil Volume for Raised Beds and Plant Pots in R.

```r
install.packages("gardenvolume", repos = c("https://ello-lithuania.r-universe.dev", "https://cloud.r-project.org"))
library(gardenvolume)

litres <- bed_volume(2.4, 1.2, 30)   # 864 litres
bags_needed(litres, 50)               # 18 bags
pot_volume(30, 20, 28)                # litres in one pot
```

Made for [Sodybai.lt](https://sodybai.lt/). Source and issues: https://github.com/ello-lithuania/garden-volume
