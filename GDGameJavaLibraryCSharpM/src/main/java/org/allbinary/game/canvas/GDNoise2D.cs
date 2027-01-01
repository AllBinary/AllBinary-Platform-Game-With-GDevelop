// Generated Code Do Not Modify

using System;
using System.Linq;
using Random = java.util.Random;

namespace org.allbinary.game.canvas;

// Scene-local 2D simplex noise for procedural terrain expressions. 
public class GDNoise2D
{
    private static readonly double SKEW = (Math.Sqrt(3) - 1) / 2;
    private static readonly double UNSKEW = (3 - Math.Sqrt(3)) / 6;
    private static readonly int[] X = new int[] { 1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0 };
    private static readonly int[] Y = new int[] { 1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1 };
    private readonly int[] permutation = new int[256];
    private int seedField = 0;
    public GDNoise2D()
    {
        this.setSeed(0);
    }

    public virtual int seed()
    {
        return this.seedField;
    }

    public virtual void setSeed(int seed)
    {
        this.seedField = seed;
        Random random = new Random(seed);
        for (int i = 0; i < this.permutation.Length; i++) {
            int j = random.nextInt(i + 1);
            this.permutation[i] = this.permutation[j];
            this.permutation[j] = i;
        }
    }

    private double contribution(int i, int j, double x, double y)
    {
        double weight = 0.5 - x * x - y * y;
        if (weight <= 0.0) {
            return 0.0;
        }
        int gradient = JavaOps.rem(this.permutation[(i + this.permutation[j & 255]) & 255], GDNoise2D.X.Length);
        double square = weight * weight;
        return square * square * (x * GDNoise2D.X[gradient] + y * GDNoise2D.Y[gradient]);
    }

    public virtual double value(double x, double y)
    {
        double skew = (x + y) * GDNoise2D.SKEW;
        int i = ((int) Math.Floor(x + skew));
        int j = ((int) Math.Floor(y + skew));
        double unskew = (i + j) * GDNoise2D.UNSKEW;
        double a = x - ((double) i) + unskew;
        double b = y - ((double) j) + unskew;
        int stepX = (a > b ? 1 : 0);
        int stepY = 1 - stepX;
        double far = 2 * GDNoise2D.UNSKEW - 1;
        double total = this.contribution(i, j, a, b) + this.contribution(i + stepX, j + stepY, a - ((double) stepX) + GDNoise2D.UNSKEW, b - ((double) stepY) + GDNoise2D.UNSKEW) + this.contribution(i + 1, j + 1, a + far, b + far);
        return Math.Max(-1.0, Math.Min(1.0, 70.0 * total));
    }

    static GDNoise2D()
    {
    }

}

