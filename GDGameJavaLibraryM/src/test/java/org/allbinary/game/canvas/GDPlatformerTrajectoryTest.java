package org.allbinary.game.canvas;

import junit.framework.TestCase;

public final class GDPlatformerTrajectoryTest extends TestCase {
    public void testKnownCurve() {
        // Fall and upward motion both contribute after the first 200 ms.
        assertEquals(0.4, GDPlatformerTrajectory.peakTime(0.2, 600, 1000, 700), 1e-9);
        assertEquals(-140, GDPlatformerTrajectory.jumpY(0.4, 0.2, 600, 1000, 700), 1e-9);
        assertEquals(600, GDPlatformerTrajectory.speedForHeight(-140, 0.2, 1000, 700), 1e-9);
        assertEquals(0.2, GDPlatformerTrajectory.crossingTime(-100, false, 0.2, 600, 1000, 700), 1e-9);
        assertEquals(0.6, GDPlatformerTrajectory.crossingTime(-100, true, 0.2, 600, 1000, 700), 1e-9);
        assertEquals(155, GDPlatformerTrajectory.jumpY(1, 0.2, 600, 1000, 700), 1e-9);
        assertEquals(1, GDPlatformerTrajectory.crossingTime(155, true, 0.2, 600, 1000, 700), 1e-9);
        assertEquals(0.4, GDPlatformerTrajectory.crossingTime(-200, false, 0.2, 600, 1000, 700), 1e-9);
        assertEquals(0.4, GDPlatformerTrajectory.crossingTime(-200, true, 0.2, 600, 1000, 700), 1e-9);
    }

    public void testSliderRanges() {
        for (final double gravity : new double[]{100, 1000, 2000}) {
            for (final double fall : new double[]{100, 700, 2000}) {
                for (final double sustain : new double[]{0, 0.1, 0.2, 1}) {
                    for (final double height : new double[]{0, 1, 5, 140, 256, 500}) {
                        final double speed = GDPlatformerTrajectory.speedForHeight(height, sustain, gravity, fall);
                        final double peak = GDPlatformerTrajectory.peakTime(sustain, speed, gravity, fall);
                        assertEquals(-height, GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, fall), 1e-7);
                        final double up = GDPlatformerTrajectory.crossingTime(-height / 2, false, sustain, speed, gravity, fall);
                        final double down = GDPlatformerTrajectory.crossingTime(-height / 2, true, sustain, speed, gravity, fall);
                        assertTrue(up <= peak && down >= peak);
                        assertEquals(-height / 2, GDPlatformerTrajectory.jumpY(up, sustain, speed, gravity, fall), 1e-7);
                        assertEquals(-height / 2, GDPlatformerTrajectory.jumpY(down, sustain, speed, gravity, fall), 1e-7);
                    }
                }
            }
        }
    }
}
