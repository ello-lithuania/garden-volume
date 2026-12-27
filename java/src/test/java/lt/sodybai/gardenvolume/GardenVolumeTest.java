package lt.sodybai.gardenvolume;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Test;

class GardenVolumeTest {
    @Test
    void volumes() {
        assertEquals(1000, GardenVolume.bed(1, 1, 100), 1e-9);
        assertEquals(864, GardenVolume.bed(2.4, 1.2, 30), 1e-9);
        assertEquals(100 * Math.PI, GardenVolume.roundBed(2, 10), 1e-9);
        assertEquals(Math.PI, GardenVolume.pot(20, 20, 10), 1e-9);
        assertTrue(GardenVolume.pot(30, 22, 28) < GardenVolume.pot(30, 30, 28));
        assertEquals(6, GardenVolume.covers(GardenVolume.bed(3, 2, 5), 5), 1e-9);
    }

    @Test
    void bags() {
        assertEquals(18, GardenVolume.bags(864, 50));
        assertEquals(2, GardenVolume.bags(100, 50));
        assertEquals(3, GardenVolume.bags(101, 50));
        assertEquals(1, GardenVolume.bags(1e-9, 50));
        assertEquals(10, GardenVolume.bags(GardenVolume.bed(0.1, 0.3, 10) * 10, 3));
        assertThrows(IllegalArgumentException.class, () -> GardenVolume.bags(1e12, 1));
    }

    @Test
    void impossibleSizes() {
        for (double bad : new double[] {0, -1, Double.NaN, Double.POSITIVE_INFINITY}) {
            assertThrows(IllegalArgumentException.class, () -> GardenVolume.bed(bad, 1, 1));
            assertThrows(IllegalArgumentException.class, () -> GardenVolume.roundBed(1, bad));
            assertThrows(IllegalArgumentException.class, () -> GardenVolume.pot(1, bad, 1));
            assertThrows(IllegalArgumentException.class, () -> GardenVolume.bags(1, bad));
            assertThrows(IllegalArgumentException.class, () -> GardenVolume.covers(bad, 1));
        }
    }
}
