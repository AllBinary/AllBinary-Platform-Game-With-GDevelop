/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.Random

/** Scene-local 2D simplex noise for procedural terrain expressions. */
final class GDNoise2D() {
    import _root_.org.allbinary.game.canvas.GDNoise2D.{*}

    private val permutation : Array[Int] = new Array[Int](256)

    private var seed_GDNoise2D : Int = scala.compiletime.uninitialized

    //Constructor
    {
        this.setSeed(0)
    }

    def seed() : Int = {
        return this.seed_GDNoise2D
    }

    def setSeed(seed : Int) : Unit = {
        this.seed_GDNoise2D = seed
        val random : Random = new Random(seed)

        {
            var i : Int = 0
            while (i < this.permutation.length) {
                val j : Int = random.nextInt(i + 1)
                this.permutation(i) = this.permutation(j)
                this.permutation(j) = i
                i += 1
            }
        }
    }

    private def contribution(i : Int, j : Int, x : Double, y : Double) : Double = {
        val weight : Double = (0.5 - (x * x)) - (y * y)
        if (weight <= 0) {
            return 0
        }
        val gradient : Int = this.permutation((i + this.permutation(j & 255)) & 255) % GDNoise2D.X.length
        val square : Double = weight * weight
        return (square * square) * ((x * GDNoise2D.X(gradient)) + (y * GDNoise2D.Y(gradient)))
    }

    def value(x : Double, y : Double) : Double = {
        val skew : Double = (x + y) * GDNoise2D.SKEW
        val i : Int = Math.floor(x + skew).toInt
        val j : Int = Math.floor(y + skew).toInt
        val unskew : Double = (i + j) * GDNoise2D.UNSKEW
        val a : Double = (x - i) + unskew
        val b : Double = (y - j) + unskew
        val stepX : Int = (if (a > b) 1 else 0)
        val stepY : Int = 1 - stepX
        val far : Double = (2 * GDNoise2D.UNSKEW) - 1
        val total : Double = (this.contribution(i, j, a, b) + this.contribution(i + stepX, j + stepY, (a - stepX) + GDNoise2D.UNSKEW, (b - stepY) + GDNoise2D.UNSKEW)) + this.contribution(i + 1, j + 1, a + far, b + far)
        return Math.max(-1.0, Math.min(1.0, 70 * total))
    }

}

object GDNoise2D {
    private val SKEW : Double = (Math.sqrt(3) - 1) / 2

    private val UNSKEW : Double = (3 - Math.sqrt(3)) / 6

    private val X : Array[Int] = Array[Int](1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0)

    private val Y : Array[Int] = Array[Int](1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1)

}


