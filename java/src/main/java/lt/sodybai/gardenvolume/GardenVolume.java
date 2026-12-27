package lt.sodybai.gardenvolume;

/**
 * Volumes of soil, compost and mulch, in litres. Every method throws an
 * {@link IllegalArgumentException} when a value is zero, negative or not a finite number.
 */
public final class GardenVolume {
    private GardenVolume() {
    }

    /**
     * Litres that fill a rectangular bed.
     *
     * @param lengthM length in metres
     * @param widthM width in metres
     * @param depthCm depth of the layer in centimetres
     * @return litres
     */
    public static double bed(double lengthM, double widthM, double depthCm) {
        positive(lengthM, widthM, depthCm);
        return lengthM * widthM * depthCm * 10;
    }

    /**
     * Litres that fill a round bed.
     *
     * @param diameterM diameter in metres
     * @param depthCm depth of the layer in centimetres
     * @return litres
     */
    public static double roundBed(double diameterM, double depthCm) {
        positive(diameterM, depthCm);
        return Math.PI * diameterM * diameterM / 4 * depthCm * 10;
    }

    /**
     * Litres that fill a round pot which may be narrower at the bottom.
     *
     * @param topCm diameter at the top in centimetres
     * @param bottomCm diameter at the bottom in centimetres
     * @param heightCm height in centimetres
     * @return litres
     */
    public static double pot(double topCm, double bottomCm, double heightCm) {
        positive(topCm, bottomCm, heightCm);
        double a = topCm / 2;
        double b = bottomCm / 2;
        return Math.PI * heightCm / 3 * (a * a + a * b + b * b) / 1000;
    }

    /**
     * Whole bags needed for the given volume.
     *
     * @param litres volume to fill
     * @param bagLitres volume of one bag
     * @return number of bags
     */
    public static long bags(double litres, double bagLitres) {
        positive(litres, bagLitres);
        double count = litres / bagLitres;
        if (count > 1e9) {
            throw new IllegalArgumentException("too many bags");
        }
        // Rounding first keeps 30.000000000000004 / 3 from asking for an extra bag.
        return Math.max(1, (long) Math.ceil(Math.rint(count * 1e6) / 1e6));
    }

    /**
     * Square metres covered by the given volume spread to the given depth.
     *
     * @param litres volume to spread
     * @param depthCm depth of the layer in centimetres
     * @return square metres
     */
    public static double covers(double litres, double depthCm) {
        positive(litres, depthCm);
        return litres / (depthCm * 10);
    }

    private static void positive(double... values) {
        for (double v : values) {
            if (!(v > 0) || Double.isInfinite(v)) {
                throw new IllegalArgumentException("values must be greater than zero");
            }
        }
    }
}
