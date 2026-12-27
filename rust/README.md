# garden-volume

Soil, compost and mulch volumes for raised beds and pots. No dependencies.

```rust
use garden_volume::{bags, bed};

let litres = bed(2.4, 1.2, 30.0)?; // metres, metres, centimetres
assert_eq!(litres.round(), 864.0);
assert_eq!(bags(litres, 50.0)?, 18);
# Ok::<(), garden_volume::Error>(())
```

Inputs that make no sense are returned as an `Error` instead of a wrong number.

Made by [sodybai.lt](https://sodybai.lt/), a Lithuanian shop for home and garden. MIT licence.
