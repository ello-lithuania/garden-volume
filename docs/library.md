# Python library

```python
import garden_volume as gv

litres = gv.bed(2.4, 1.2, 30)
print(round(litres), gv.bags(litres, 50))   # 864 18
```

All functions return litres unless noted, and raise `ValueError` for sizes that are zero, negative or infinite.

| Function | Arguments | Returns |
| --- | --- | --- |
| `bed(length_m, width_m, depth_cm)` | metres, metres, centimetres | litres |
| `round_bed(diameter_m, depth_cm)` | metres, centimetres | litres |
| `pot(top_cm, bottom_cm, height_cm)` | centimetres | litres |
| `bags(litres, bag_litres)` | litres | whole number of bags |
| `covers(litres, depth_cm)` | litres, centimetres | square metres |

The repository also contains versions of the same calculations for other languages, for example Rust and D.
