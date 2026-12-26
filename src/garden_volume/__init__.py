"""Volume of soil, compost, mulch or gravel for beds and pots, in litres."""

import math

__version__ = "1.0.0"


def _positive(*values):
    for v in values:
        if not (0 < v < math.inf):
            raise ValueError("sizes must be above zero")


def bed(length_m, width_m, depth_cm):
    _positive(length_m, width_m, depth_cm)
    return length_m * width_m * depth_cm * 10


def round_bed(diameter_m, depth_cm):
    _positive(diameter_m, depth_cm)
    return math.pi * (diameter_m / 2) ** 2 * depth_cm * 10


def pot(top_cm, bottom_cm, height_cm):
    """Round pot that narrows towards the bottom (a cut cone)."""
    _positive(top_cm, bottom_cm, height_cm)
    a, b = top_cm / 2, bottom_cm / 2
    return math.pi * height_cm / 3 * (a * a + a * b + b * b) / 1000


def bags(litres, bag_litres):
    _positive(bag_litres)
    return math.ceil(round(litres / bag_litres, 9))


def covers(litres, depth_cm):
    """Area in square metres that a volume covers at a given depth."""
    _positive(litres, depth_cm)
    return litres / (depth_cm * 10)
