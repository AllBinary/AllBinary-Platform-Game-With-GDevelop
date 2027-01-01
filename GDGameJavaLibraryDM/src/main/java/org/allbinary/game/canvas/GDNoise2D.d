// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDNoise2D;

import jall;
static import java_util_Random;

//Scene-local 2D simplex noise for procedural terrain expressions.
final class GDNoise2D : JObjectBase
{
    alias Random = java_util_Random.Random;
    private int[] permutation; alias permutation_jfield = permutation;
    private int seed_jfield;
    private static __gshared double jcell_SKEW = 0;
    private static ref double SKEW() { jclinit(); return jcell_SKEW; }
    private static __gshared double jcell_UNSKEW = 0;
    private static ref double UNSKEW() { jclinit(); return jcell_UNSKEW; }
    private static __gshared int[] jcell_X;
    private static ref int[] X() { jclinit(); return jcell_X; }
    private static __gshared int[] jcell_Y;
    private static ref int[] Y() { jclinit(); return jcell_Y; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SKEW = (Math.sqrt(3) - 1.0) / 2.0;
    jcell_UNSKEW = (3.0 - Math.sqrt(3)) / 6.0;
    jcell_X = jtyped(cast(int[])[1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0]);
    jcell_Y = jtyped(cast(int[])[1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1]);
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDNoise2D()
{
    this.permutation = new int[](256);
}
    

    this()
    {
        this.jfields_GDNoise2D();
        this.setSeed(0);
    }
    

    int seed()
    {
        return this.seed_jfield;
    }
    

    void setSeed(int seed)
    {
        this.seed_jfield = seed;
        Random random = new Random(seed);
        for (int i = 0; i < cast(int) this.permutation.length; i++) {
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
        int gradient = jrem(this.permutation[(i + this.permutation[j & 255]) & 255], cast(int) GDNoise2D.X.length);
        double square = weight * weight;
        return square * square * (x * GDNoise2D.X[gradient] + y * GDNoise2D.Y[gradient]);
    }
    

    double value(double x, double y)
    {
        double skew = (x + y) * GDNoise2D.SKEW;
        int i = jdoubleToInt(Math.floor(x + skew));
        int j = jdoubleToInt(Math.floor(y + skew));
        double unskew = cast(double) ((i + j)) * GDNoise2D.UNSKEW;
        double a = x - cast(double) (i) + unskew;
        double b = y - cast(double) (j) + unskew;
        int stepX = (a > b ? 1 : 0);
        int stepY = 1 - stepX;
        double far = 2.0 * GDNoise2D.UNSKEW - 1.0;
        double total = this.contribution(i, j, a, b) + this.contribution(i + stepX, j + stepY, a - cast(double) (stepX) + GDNoise2D.UNSKEW, b - cast(double) (stepY) + GDNoise2D.UNSKEW) + this.contribution(i + 1, j + 1, a + far, b + far);
        return Math.max(-1.0, Math.min(1.0, 70.0 * total));
    }
}

