/// Soil, compost and mulch volumes for raised beds and pots.
module garden_volume;

import std.exception : enforce;
import std.math : PI, ceil, isFinite, round;

private void positive(double[] values...) @safe
{
    foreach (v; values)
        enforce(isFinite(v) && v > 0, "values must be greater than zero");
}

/// Litres that fill a rectangular bed.
double bed(double lengthM, double widthM, double depthCm) @safe
{
    positive(lengthM, widthM, depthCm);
    return lengthM * widthM * depthCm * 10;
}

/// Litres that fill a round bed.
double roundBed(double diameterM, double depthCm) @safe
{
    positive(diameterM, depthCm);
    return PI * (diameterM / 2) ^^ 2 * depthCm * 10;
}

/// Litres that fill a round pot which may be narrower at the bottom.
double pot(double topCm, double bottomCm, double heightCm) @safe
{
    positive(topCm, bottomCm, heightCm);
    immutable a = topCm / 2, b = bottomCm / 2;
    return PI * heightCm / 3 * (a * a + a * b + b * b) / 1000;
}

/// Whole bags needed for the given volume.
long bags(double litres, double bagLitres) @safe
{
    positive(litres, bagLitres);
    // Rounding first keeps 30.000000000000004 / 3 from asking for an extra bag.
    return cast(long) ceil(round(litres / bagLitres * 1e9) / 1e9);
}

/// Square metres covered by the given volume spread to the given depth.
double covers(double litres, double depthCm) @safe
{
    positive(litres, depthCm);
    return litres / (depthCm * 10);
}

unittest
{
    import std.exception : assertThrown;
    import std.math : isClose;

    assert(isClose(bed(1, 1, 100), 1000));
    assert(isClose(bed(2.4, 1.2, 30), 864));
    assert(isClose(roundBed(2, 10), 100 * PI));
    assert(isClose(pot(20, 20, 10), PI));
    assert(pot(30, 22, 28) < pot(30, 30, 28));
    assert(isClose(covers(bed(3, 2, 5), 5), 6));
    assert(bags(100, 50) == 2);
    assert(bags(101, 50) == 3);
    assert(bags(bed(0.1, 0.3, 10) * 10, 3) == 10);
    foreach (bad; [0.0, -1.0, double.nan, double.infinity])
    {
        assertThrown(bed(bad, 1, 1));
        assertThrown(roundBed(1, bad));
        assertThrown(pot(1, bad, 1));
        assertThrown(bags(1, bad));
        assertThrown(covers(bad, 1));
    }
}
