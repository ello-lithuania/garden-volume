/* Substrate volume of garden beds and pots in litres, bags needed and area covered. Plain C99, no allocations. */
/* SPDX-License-Identifier: MIT */
#ifndef GARDEN_VOLUME_H
#define GARDEN_VOLUME_H

#ifdef __cplusplus
extern "C" {
#endif

/* All functions return NAN when a size is not above zero or not finite. */

/* Rectangular bed: length and width in metres, depth in centimetres. Litres. */
double gv_bed(double length_m, double width_m, double depth_cm);

/* Round bed: diameter in metres, depth in centimetres. Litres. */
double gv_round_bed(double diameter_m, double depth_cm);

/* Round pot that narrows towards the bottom, inner sizes in centimetres. Litres. */
double gv_pot(double top_cm, double bottom_cm, double height_cm);

/* Whole bags needed for a volume, or -1 when the input is not valid. */
long gv_bags(double litres, double bag_litres);

/* Area in square metres that a volume covers at a given depth. */
double gv_covers(double litres, double depth_cm);

#ifdef __cplusplus
}
#endif

#endif
