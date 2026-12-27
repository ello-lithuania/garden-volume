/* SPDX-License-Identifier: MIT */
#include "garden_volume.h"

#include <math.h>

#define GV_PI 3.14159265358979323846

static int ok(double v)
{
    return isfinite(v) && v > 0;
}

double gv_bed(double length_m, double width_m, double depth_cm)
{
    if (!ok(length_m) || !ok(width_m) || !ok(depth_cm)) {
        return NAN;
    }
    return length_m * width_m * depth_cm * 10;
}

double gv_round_bed(double diameter_m, double depth_cm)
{
    if (!ok(diameter_m) || !ok(depth_cm)) {
        return NAN;
    }
    return GV_PI * (diameter_m / 2) * (diameter_m / 2) * depth_cm * 10;
}

double gv_pot(double top_cm, double bottom_cm, double height_cm)
{
    double a = top_cm / 2, b = bottom_cm / 2;

    if (!ok(top_cm) || !ok(bottom_cm) || !ok(height_cm)) {
        return NAN;
    }
    return GV_PI * height_cm / 3 * (a * a + a * b + b * b) / 1000;
}

long gv_bags(double litres, double bag_litres)
{
    double n;

    if (!isfinite(litres) || litres < 0 || !ok(bag_litres)) {
        return -1;
    }
    /* Rounded first, so that 0.3 / 0.1 gives 3 bags and not 4. */
    n = ceil(rint(litres / bag_litres * 1e9) / 1e9);
    return n > 2147483647.0 ? -1 : (long)n;
}

double gv_covers(double litres, double depth_cm)
{
    if (!ok(litres) || !ok(depth_cm)) {
        return NAN;
    }
    return litres / (depth_cm * 10);
}
