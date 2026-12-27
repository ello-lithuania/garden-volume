# garden-volume

Soil, compost and mulch volumes for raised beds and pots. Plain Ruby 2.7 or newer, no dependencies.

```ruby
require "garden_volume"

litres = GardenVolume.bed(2.4, 1.2, 30) # metres, metres, centimetres
litres.round                            # => 864
GardenVolume.bags(litres, 50)           # => 18
```

Add it to a `Gemfile` straight from GitHub:

```ruby
gem "garden-volume", github: "ello-lithuania/garden-volume", glob: "ruby/*.gemspec"
```

Inputs that make no sense raise an `ArgumentError` instead of giving a wrong number.

Made by [sodybai.lt](https://sodybai.lt/), a Lithuanian shop for home and garden, including [raised beds](https://sodybai.lt/produkto-kategorija/pakeltos-lysves/) (in Lithuanian). MIT licence.
