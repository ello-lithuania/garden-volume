/* Expected values come from the Python version in this repository. */
#include "garden_volume.h"

#include <math.h>
#include <stdio.h>

static int failed, passed;

static void check(int ok, int line)
{
    if (ok) {
        passed++;
    } else {
        failed++;
        printf("line %d failed\n", line);
    }
}

static void close_to(double got, double want, int line)
{
    check(fabs(got - want) <= 1e-9 * (1 + fabs(want)), line);
}

int main(void)
{

    close_to(gv_bed(2.4, 1.2, 30), 863.9999999999999, __LINE__);
    close_to(gv_bed(0.5, 0.25, 7.5), 9.375, __LINE__);
    close_to(gv_round_bed(1.5, 20), 353.4291735288517, __LINE__);
    close_to(gv_pot(30, 20, 28), 13.927727430914748, __LINE__);
    close_to(gv_pot(12, 12, 10), 1.1309733552923256, __LINE__);
    close_to(gv_bags(864, 50), 18.0, __LINE__);
    close_to(gv_bags(0.3, 0.1), 3.0, __LINE__);
    close_to(gv_bags(100, 50), 2.0, __LINE__);
    close_to(gv_covers(500, 5), 10.0, __LINE__);
    check(isnan(gv_bed(0, 1, 1)), __LINE__);
    check(isnan(gv_bed(1, -1, 1)), __LINE__);
    check(isnan(gv_pot(INFINITY, 1, 1)), __LINE__);
    check(isnan(gv_round_bed(NAN, 1)), __LINE__);
    check(isnan(gv_covers(1, 0)), __LINE__);
    check(gv_bags(10, 0) == -1, __LINE__);
    check(gv_bags(-1, 50) == -1, __LINE__);
    check(gv_bags(NAN, 50) == -1, __LINE__);
    check(gv_bags(1e300, 1) == -1, __LINE__);

    printf("%d passed, %d failed\n", passed, failed);
    return failed != 0;
}
