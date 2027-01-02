
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer
import java.util.HashMap
import java.util.WeakHashMap

open class GDCurvePath : java.lang.Object {
    constructor() : super()

    open class Track : java.lang.Object {
        constructor() : super()

        @JvmField val points: ArrayList<DoubleArray?> = ArrayList<DoubleArray?>()

        @JvmField var length: Double = 0.0

        @JvmField var x: Double = 0.0

        @JvmField var y: Double = 0.0

        @JvmField var cx: Double = 0.0

        @JvmField var cy: Double = 0.0

        open fun add(x: Double, y: Double) {
            if (!this.points.isEmpty()) {
                this.length += Math.hypot(x - this.x, y - this.y)
            }
            this.x = x
            this.y = y
            this.points.add(doubleArrayOf(x, y, this.length))
        }

        open fun cubic(a: Double, b: Double, c: Double, d: Double, e: Double, f: Double) {
            val startX: Double = this.x
            val startY: Double = this.y
            var i: Int = 1
            while (i <= 48) {
                val t: Double = i.toDouble() / 48.0
                val u: Double = 1.0 - t
                this.add(u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f)
                i++
            }
            this.cx = c
            this.cy = d
        }

        open fun parse(svg: String?) {
            var index: Int = 0
            var mode: Char = 'M'
            val values: DoubleArray = DoubleArray(6)
            var count: Int = 0
            while (index < svg!!.length) {
                val first: Char = svg!![index]
                if (java.lang.Character.isWhitespace(first) || first.code == 44) {
                    index++
                    continue
                }
                if (java.lang.Character.isLetter(first)) {
                    mode = first
                    index++
                    if (mode.code == 122 || mode.code == 90) {
                        this.add(this.points.get(0)!![0], this.points.get(0)!![1])
                    }
                    continue
                }
                val start: Int = index
                if (first.code == 45 || first.code == 43) {
                    index++
                }
                while (index < svg!!.length && java.lang.Character.isDigit(svg!![index])) {
                    index++
                }
                if (index < svg!!.length && svg!![index].code == 46) {
                    index++
                    while (index < svg!!.length && java.lang.Character.isDigit(svg!![index])) {
                        index++
                    }
                }
                val base: Double = if (java.lang.Character.isLowerCase(mode)) if (count % 2 == 0) this.x else this.y else 0.0
                values[count++] = base + java.lang.Double.parseDouble(svg!!.substring(start, index))
                when (java.lang.Character.toUpperCase(mode)) {
                    'M', 'L' -> {
                        if (count == 2) {
                            this.add(values[0], values[1])
                            count = 0
                        }
                    }
                    'C' -> {
                        if (count == 6) {
                            this.cubic(values[0], values[1], values[2], values[3], values[4], values[5])
                            count = 0
                        }
                    }
                    'S' -> {
                        if (count == 4) {
                            this.cubic(2.0 * this.x - this.cx, 2.0 * this.y - this.cy, values[0], values[1], values[2], values[3])
                            count = 0
                        }
                    }
                    else -> {
                        throw IllegalArgumentException("Unsupported SVG command " + mode)
                    }
                }
            }
            if (count != 0 || this.length == 0.0) {
                throw IllegalArgumentException("Incomplete SVG path")
            }
        }

    }

    open class Motion : java.lang.Object {
        @JvmField var track: GDCurvePath.Track? = null

        @JvmField var x: Double = 0.0

        @JvmField var y: Double = 0.0

        @JvmField var repeat: Boolean = false

        @JvmField var speed: Double = 0.0

        @JvmField var target: Double = 0.0

        @JvmField var acceleration: Double = 0.0

        @JvmField var offset: Double = 0.0

        @JvmField var angle: Double = 0.0

        constructor(track: GDCurvePath.Track?, layer: GDGameLayer?, repeat: Boolean) : super() {
            this.track = track
            this.x = layer!!.getXP().toDouble() - track!!.points.get(0)!![0]
            this.y = layer!!.getYP().toDouble() - track!!.points.get(0)!![1]
            this.repeat = repeat
        }

    }

    private val paths: HashMap<String?, GDCurvePath.Track?> = HashMap<String?, GDCurvePath.Track?>()

    private val motions: WeakHashMap<GDGameLayer?, GDCurvePath.Motion?> = WeakHashMap<GDGameLayer?, GDCurvePath.Motion?>()

    open fun create(name: String?, svg: String?) {
        val track: GDCurvePath.Track = GDCurvePath.Track()
        track.parse(svg)
        this.paths.put(name, track)
    }

    open fun endpoint(name: String?, horizontal: Boolean): Double {
        if (!this.paths.containsKey(name)) {
            return 0.0
        }
        val track: GDCurvePath.Track? = this.paths.get(name)
        return if (horizontal) track!!.x else track!!.y
    }

    open fun scale(name: String?, x: Double, y: Double) {
        val result: GDCurvePath.Track = GDCurvePath.Track()
        for (point in this.paths.get(name)!!.points) {
            result.add(x * point!![0], y * point!![1])
        }
        this.paths.put(name, result)
    }

    open fun assign(owner: GDGameLayer?, name: String?, repeat: Boolean) {
        this.motions.put(owner, GDCurvePath.Motion(this.paths.get(name), owner, repeat))
    }

    open fun position(owner: GDGameLayer?, offset: Double) {
        if (this.motions.containsKey(owner)) {
            this.motions.get(owner)!!.offset = offset
        }
    }

    open fun accelerate(owner: GDGameLayer?, target: Double, amount: Double) {
        if (!this.motions.containsKey(owner)) {
            return
        }
        val motion: GDCurvePath.Motion? = this.motions.get(owner)
        motion!!.target = target
        motion!!.acceleration = Math.abs(amount)
    }

    open fun speed(owner: GDGameLayer?): Double {
        return if (this.motions.containsKey(owner)) this.motions.get(owner)!!.speed else 0.0
    }

    open fun angle(owner: GDGameLayer?): Double {
        return if (this.motions.containsKey(owner)) this.motions.get(owner)!!.angle else 0.0
    }

    open fun step(layer: GDGameLayer?, delta: Long) {
        if (!this.motions.containsKey(layer)) {
            return
        }
        val motion: GDCurvePath.Motion? = this.motions.get(layer)
        val change: Double = motion!!.acceleration * delta.toDouble() / 1000.0
        motion!!.speed += Math.max(-change, Math.min(change, motion!!.target - motion!!.speed))
        val track: GDCurvePath.Track? = motion!!.track
        motion!!.offset += motion!!.speed * delta.toDouble() / 1000.0
        if (motion!!.repeat) {
            motion!!.offset -= Math.floor(motion!!.offset / track!!.length) * track!!.length
        } else {
            motion!!.offset = Math.max(0.0, Math.min(track!!.length, motion!!.offset))
        }
        var high: Int = track!!.points.size - 1
        var low: Int = 0
        while (high - low > 1) {
            val middle: Int = (high + low) / 2
            if (track!!.points.get(middle)!![2] < motion!!.offset) {
                low = middle
            } else {
                high = middle
            }
        }
        val a: DoubleArray? = track!!.points.get(low)
        val b: DoubleArray? = track!!.points.get(high)
        val t: Double = (motion!!.offset - a!![2]) / Math.max(1.0E-6, b!![2] - a!![2])
        motion!!.angle = Math.toDegrees(Math.atan2(b!![1] - a!![1], b!![0] - a!![0])) + (if (motion!!.speed < 0.0) 180 else 0).toDouble()
        if (motion!!.angle < 0.0) {
            motion!!.angle += 360.toDouble()
        }
        layer!!.gdObject.setX(Math.round(motion!!.x + a!![0] + (b!![0] - a!![0]) * t).toInt())
        layer!!.gdObject.setY(Math.round(motion!!.y + a!![1] + (b!![1] - a!![1]) * t).toInt())
        layer!!.updatePosition()
    }

}


