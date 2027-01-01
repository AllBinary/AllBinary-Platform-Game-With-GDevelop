// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Scene-local 2D simplex noise for procedural terrain expressions. 
class GDNoise2D : JObjectBase
{
    int[]@ permutation_GDNoise2D;
    int seed_GDNoise2D;

    // Java field initializers run after the super constructor
    void jfields_GDNoise2D()
    {
    @this.permutation_GDNoise2D = array<int>(256);
    
    }
    

    GDNoise2D@ jinit_GDNoise2D()
    {
        this.jfields_GDNoise2D();
        this.setSeed(0);
        return this;
    }
    

    int seed()
    {
        return this.seed_GDNoise2D;
    }
    

    void setSeed(int seed)
    {
        this.seed_GDNoise2D = seed;
        Random@ random = Random().jinit_Random(seed);
        for (int i = 0; i < int(this.permutation_GDNoise2D.length()); i++) {
            int j = random.nextInt(i + 1);
            this.permutation_GDNoise2D[i] = this.permutation_GDNoise2D[j];
            this.permutation_GDNoise2D[j] = i;
        }
    }
    

    double contribution(int i, int j, double x, double y)
    {
        double weight = 0.5 - x * x - y * y;
        if (weight <= 0.0) {
            return 0.0;
        }
        int gradient = jrem(int(GDNoise2D::X.length()), this.permutation_GDNoise2D[(i + this.permutation_GDNoise2D[j & 255]) & 255]);
        double square = weight * weight;
        return square * square * (x * GDNoise2D::X[gradient] + y * GDNoise2D::Y[gradient]);
    }
    

    double value(double x, double y)
    {
        double skew = (x + y) * GDNoise2D::SKEW;
        int i = int(jdoubleToInt(Math::floor(x + skew)));
        int j = int(jdoubleToInt(Math::floor(y + skew)));
        double unskew = double((i + j)) * GDNoise2D::UNSKEW;
        double a = x - double(i) + unskew;
        double b = y - double(j) + unskew;
        int stepX = (b < a ? 1 : 0);
        int stepY = 1 - stepX;
        double far = 2.0 * GDNoise2D::UNSKEW - 1.0;
        double total = this.contribution(i, j, a, b) + this.contribution(i + stepX, j + stepY, a - double(stepX) + GDNoise2D::UNSKEW, b - double(stepY) + GDNoise2D::UNSKEW) + this.contribution(i + 1, j + 1, a + far, b + far);
        return Math::max(-1.0, Math::min(1.0, 70.0 * total));
    }
}

namespace GDNoise2D
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        jcell_SKEW = (Math::sqrt(3) - 1.0) / 2.0;
        jcell_UNSKEW = (3.0 - Math::sqrt(3)) / 6.0;
        @jcell_X = array<int> = {1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0};
        @jcell_Y = array<int> = {1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1};
    }

    double jcell_SKEW;
    double get_SKEW() property { jclinit(); return jcell_SKEW; }
    void set_SKEW(double value) property { jclinit(); jcell_SKEW = value; }
    double jpostAdd_SKEW(int delta) { jclinit(); double old = jcell_SKEW; jcell_SKEW = double(old + delta); return old; }

    double jcell_UNSKEW;
    double get_UNSKEW() property { jclinit(); return jcell_UNSKEW; }
    void set_UNSKEW(double value) property { jclinit(); jcell_UNSKEW = value; }
    double jpostAdd_UNSKEW(int delta) { jclinit(); double old = jcell_UNSKEW; jcell_UNSKEW = double(old + delta); return old; }

    int[]@ jcell_X;
    int[]@ get_X() property { jclinit(); return jcell_X; }
    void set_X(int[]@ value) property { jclinit(); @jcell_X = value; }

    int[]@ jcell_Y;
    int[]@ get_Y() property { jclinit(); return jcell_Y; }
    void set_Y(int[]@ value) property { jclinit(); @jcell_Y = value; }
}

