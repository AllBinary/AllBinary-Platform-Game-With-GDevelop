// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/Random.dart';

// Scene-local 2D simplex noise for procedural terrain expressions. 
class GDNoise2D {
    static final double SKEW = (JMath.sqrt(3.0) - 1.0) / 2.0;
    static final double UNSKEW = (3.0 - JMath.sqrt(3.0)) / 6.0;
    static final List<int> X = jTagJavaArray('INT', <int>[1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0]);
    static final List<int> Y = jTagJavaArray('INT', <int>[1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1]);
    late List<int> permutation;
    int seed_jfield = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDNoise2D() {
    this.permutation = jTagJavaArray('INT', List<int>.filled(256, 0));
    this.seed_jfield = 0;
    }
    

    GDNoise2D() {
        this.initFieldsGDNoise2D();
        this.setSeed(0);
    }
    

    int seed() {
        return this.seed_jfield;
    }
    

    void setSeed(int seed) {
        this.seed_jfield = seed;
        final Random random = Random(seed);
        for (int i = 0; i < this.permutation.length; i++) {
            final int j = random.nextInt(i + 1);
            this.permutation[i] = this.permutation[j];
            this.permutation[j] = i;
        }
    }
    

    double contribution(int i, int j, double x, double y) {
        final double weight = 0.5 - x * x - y * y;
        if (weight <= 0.0) {
            return 0.0;
        }
        final int gradient = (this.permutation[(i + (this.permutation[j & 255] as int)) & 255]).remainder((GDNoise2D.X.length as int));
        final double square = weight * weight;
        return square * square * (x * (GDNoise2D.X[gradient]).toDouble() + y * (GDNoise2D.Y[gradient]).toDouble());
    }
    

    double value(double x, double y) {
        final double skew = (x + y) * GDNoise2D.SKEW;
        final int i = JMath.toInt32(JMath.floor(x + skew));
        final int j = JMath.toInt32(JMath.floor(y + skew));
        final double unskew = (jint((i + j))).toDouble() * GDNoise2D.UNSKEW;
        final double a = x - (i).toDouble() + unskew;
        final double b = y - (j).toDouble() + unskew;
        final int stepX = (a > b ? 1 : 0);
        final int stepY = 1 - stepX;
        final double far = 2.0 * GDNoise2D.UNSKEW - 1.0;
        final double total = this.contribution(i, j, a, b) + this.contribution(jint(i + stepX), jint(j + stepY), a - (stepX).toDouble() + GDNoise2D.UNSKEW, b - (stepY).toDouble() + GDNoise2D.UNSKEW) + this.contribution(jint(i + 1), jint(j + 1), a + far, b + far);
        return JMath.maxDouble(-1.0, JMath.minDouble(1.0, 70.0 * total));
    }
}

