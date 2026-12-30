// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.Random;

// Scene-local 2D simplex noise for procedural terrain expressions. 
class GDNoise2D {
    private static final SKEW : Float = (Math.sqrt(3) - 1.0) / 2.0;
    private static final UNSKEW : Float = (3.0 - Math.sqrt(3)) / 6.0;
    private static final X : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy(([1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0] : Array<Int>));
    private static final Y : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy(([1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1] : Array<Int>));
    private final permutation : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...256) 0]);
    private var seedField : Int = 0;
    public function new() {
        this.setSeed(0);
    }

    public function seed() : Int {
        return this.seedField;
    }

    public function setSeed(seed : Int) : Void {
        this.seedField = seed;
        final random : Random = new Random(seed);
        for (i in 0...this.permutation.length) {
            final j : Int = random.nextInt(i + 1);
            this.permutation[i] = this.permutation[j];
            this.permutation[j] = i;
        }
    }

    private function contribution(i : Int, j : Int, x : Float, y : Float) : Float {
        final weight : Float = 0.5 - x * x - y * y;
        if (weight <= 0.0) {
            return 0.0;
        }
        final gradient : Int = jre.lang.JavaMath.irem(this.permutation[(i + this.permutation[j & 255]) & 255], GDNoise2D.X.length);
        final square : Float = weight * weight;
        return square * square * (x* jre.lang.JavaNumber.toFloat(GDNoise2D.X[gradient]) + y* jre.lang.JavaNumber.toFloat(GDNoise2D.Y[gradient]));
    }

    public function value(x : Float, y : Float) : Float {
        final skew : Float = (x + y)* jre.lang.JavaNumber.toFloat(GDNoise2D.SKEW);
        final i : Int = jre.lang.JavaMath.d2i(Math.ffloor(x + skew));
        final j : Int = jre.lang.JavaMath.d2i(Math.ffloor(y + skew));
        final unskew : Float = (i + j) * GDNoise2D.UNSKEW;
        final a : Float = x - i + unskew;
        final b : Float = y - j + unskew;
        final stepX : Int = (a > b ? 1 : 0);
        final stepY : Int = 1 - stepX;
        final far : Float = 2 * GDNoise2D.UNSKEW - 1;
        final total : Float = this.contribution(i, j, a, b) + this.contribution(i + stepX, j + stepY, a - stepX + GDNoise2D.UNSKEW, b - stepY + GDNoise2D.UNSKEW) + this.contribution(i + 1, j + 1, a + far, b + far);
        return jre.lang.JavaMath.dmax(-1.0, jre.lang.JavaMath.dmin(1.0, 70.0 * total));
    }

}

