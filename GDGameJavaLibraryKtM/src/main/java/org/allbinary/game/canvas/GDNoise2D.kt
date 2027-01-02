
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.Random

open class GDNoise2D : java.lang.Object {
    companion object {
        private val SKEW: Double = (Math.sqrt(3.0) - 1.0) / 2.0

        private val UNSKEW: Double = (3.0 - Math.sqrt(3.0)) / 6.0

        private val X: IntArray = intArrayOf(1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0)

        private val Y: IntArray = intArrayOf(1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1)

    }

    private val permutation: IntArray = IntArray(256)

    private var seed: Int = 0

    constructor() : super() {
        this.setSeed(0)
    }

    open fun seed(): Int {
        return this.seed
    }

    open fun setSeed(seed: Int) {
        this.seed = seed
        val random: Random = Random(seed.toLong())
        var i: Int = 0
        while (i < this.permutation.size) {
            val j: Int = random.nextInt(i + 1)
            this.permutation[i] = this.permutation[j]
            this.permutation[j] = i
            i++
        }
    }

    private fun contribution(i: Int, j: Int, x: Double, y: Double): Double {
        val weight: Double = 0.5 - x * x - y * y
        if (weight <= 0.0) {
            return 0.0
        }
        val gradient: Int = this.permutation[i + this.permutation[j and 255] and 255] % GDNoise2D.X.size
        val square: Double = weight * weight
        return square * square * (x * GDNoise2D.X[gradient].toDouble() + y * GDNoise2D.Y[gradient].toDouble())
    }

    open fun value(x: Double, y: Double): Double {
        val skew: Double = (x + y) * GDNoise2D.SKEW
        val i: Int = Math.floor(x + skew).toInt()
        val j: Int = Math.floor(y + skew).toInt()
        val unskew: Double = (i + j).toDouble() * GDNoise2D.UNSKEW
        val a: Double = x - i.toDouble() + unskew
        val b: Double = y - j.toDouble() + unskew
        val stepX: Int = if (a > b) 1 else 0
        val stepY: Int = 1 - stepX
        val far: Double = 2.0 * GDNoise2D.UNSKEW - 1.0
        val total: Double = this.contribution(i, j, a, b) + this.contribution(i + stepX, j + stepY, a - stepX.toDouble() + GDNoise2D.UNSKEW, b - stepY.toDouble() + GDNoise2D.UNSKEW) + this.contribution(i + 1, j + 1, a + far, b + far)
        return Math.max(-1.0, Math.min(1.0, 70.0 * total))
    }

}


