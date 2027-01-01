/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.Random;

/** Scene-local 2D simplex noise for procedural terrain expressions. */
@groovy.transform.CompileStatic
public final class GDNoise2D {
    private static final double SKEW = (Math.sqrt(3) - 1) / 2;

    private static final double UNSKEW = (3 - Math.sqrt(3)) / 6;

    private static final int[] X = new int[] {1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0};

    private static final int[] Y = new int[] {1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1};

    private final int[] permutation = new int[256];

    private int seed;

    public GDNoise2D() {
        this.setSeed(0);
    }

    public int seed() {
        return this.seed;
    }

    public void setSeed(final int seed) {
        this.@seed = seed;
        final Random random = new Random(seed);
        for (int i = 0; i < this.permutation.length; i++) {
            final int j = random.nextInt(i + 1);
            this.permutation[i] = this.permutation[j];
            this.permutation[j] = i;
        }
    }

    private double contribution(final int i, final int j, final double x, final double y) {
        final double weight = 0.5d - x * x - y * y;
        if (weight <= 0) {
            return 0;
        }
        final int gradient = this.permutation[(i + this.permutation[j & 255]) & 255] % GDNoise2D.X.length;
        final double square = weight * weight;
        return square * square * (x * GDNoise2D.X[gradient] + y * GDNoise2D.Y[gradient]);
    }

    public double value(final double x, final double y) {
        final double skew = (x + y) * GDNoise2D.SKEW;
        final int i = ((int) Math.floor(x + skew));
        final int j = ((int) Math.floor(y + skew));
        final double unskew = (i + j) * GDNoise2D.UNSKEW;
        final double a = x - i + unskew;
        final double b = y - j + unskew;
        final int stepX = a > b ? 1 : 0;
        final int stepY = 1 - stepX;
        final double far = 2 * GDNoise2D.UNSKEW - 1;
        final double total = this.contribution(i, j, a, b) + this.contribution(i + stepX, j + stepY, a - stepX + GDNoise2D.UNSKEW, b - stepY + GDNoise2D.UNSKEW) + this.contribution(i + 1, j + 1, a + far, b + far);
        return Math.max(-1.0d, Math.min(1.0d, 70 * total));
    }

}


