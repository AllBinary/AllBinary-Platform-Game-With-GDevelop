
/* Generated Code Do Not Modify */
package org.allbinary.game.layer


open class GDRectanglePath : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDRectanglePath = GDRectanglePath()

    }

    private var left: Double = 0.0

    private var right: Double = 0.0

    private var top: Double = 0.0

    private var bottom: Double = 0.0

    private var horizontal: Double = 0.0

    private var vertical: Double = 0.0

    private var progress: Double = 0.0

    private var easing: String? = ""

    private var previousX: Int = 0

    private var previousY: Int = 0

    private var clockwise: Boolean = false

    private constructor() : super() {
    }

    constructor(layer: GDGameLayer?, width: Double, height: Double, horizontal: Double, vertical: Double, clockwise: Boolean, corner: String?, easing: String?) : super() {
        this.previousX = layer!!.getXP()
        this.previousY = layer!!.getYP()
        this.left = this.previousX.toDouble() - (if (corner!!.contains("right")) width else 0.0)
        this.top = this.previousY.toDouble() - (if (corner!!.startsWith("Bottom")) height else 0.0)
        this.right = this.left + width
        this.bottom = this.top + height
        this.horizontal = Math.max(0.001, horizontal)
        this.vertical = Math.max(0.001, vertical)
        this.clockwise = clockwise
        this.easing = easing
        this.corner(corner)
    }

    private fun duration(): Double {
        return 2.0 * (this.horizontal + this.vertical)
    }

    open fun nearestCorner(x: Double, y: Double) {
        val rightSide: Boolean = Math.abs(this.right - x) < Math.abs(this.left - x)
        val bottomSide: Boolean = Math.abs(this.bottom - y) < Math.abs(this.top - y)
        if (bottomSide) {
            this.corner(if (rightSide) "Bottom-right corner" else "Bottom-left corner")
        } else {
            this.corner(if (rightSide) "Top-right corner" else "Top-left corner")
        }
    }

    open fun corner(corner: String?) {
        when (corner!!) {
            "Top-right corner" -> {
                this.progress = this.horizontal / this.duration()
            }
            "Bottom-right corner" -> {
                this.progress = 0.5
            }
            "Bottom-left corner" -> {
                this.progress = 0.5 + this.horizontal / this.duration()
            }
            else -> {
                this.progress = 0.0
            }
        }
    }

    private fun edge(): Int {
        val t: Double = this.progress * this.duration()
        if (t < this.horizontal) {
            return 0
        }
        if (t < this.horizontal + this.vertical) {
            return 1
        }
        if (t < 2.0 * this.horizontal + this.vertical) {
            return 2
        }
        return 3
    }

    open fun matches(condition: String?): Boolean {
        val edge: Int = this.edge()
        val moving: Int = (edge + (if (this.clockwise) 0 else 2)) % 4
        when (condition!!) {
            "IsMovingClockwise" -> {
                return this.clockwise
            }
            "IsMovingRight" -> {
                return moving == 0
            }
            "IsMovingDown" -> {
                return moving == 1
            }
            "IsMovingLeft" -> {
                return moving == 2
            }
            "IsMovingUp" -> {
                return moving == 3
            }
            "IsOnTop" -> {
                return edge == 0
            }
            "IsOnRight" -> {
                return edge == 1
            }
            "IsOnBottom" -> {
                return edge == 2
            }
            "IsOnLeft" -> {
                return edge == 3
            }
            else -> {
                throw IllegalArgumentException(condition)
            }
        }
        throw IllegalStateException()
    }

    open fun value(property: String?): Double {
        when (property!!) {
            "HorizontalEdgeDuration" -> {
                return this.horizontal
            }
            "VerticalEdgeDuration" -> {
                return this.vertical
            }
            "Left" -> {
                return this.left
            }
            "Right" -> {
                return this.right
            }
            "Top" -> {
                return this.top
            }
            "Bottom" -> {
                return this.bottom
            }
            "Width" -> {
                return this.right - this.left
            }
            "Height" -> {
                return this.bottom - this.top
            }
            "LoopDuration" -> {
                return this.duration()
            }
            "CurrentTime" -> {
                return this.progress * this.duration()
            }
            else -> {
                throw IllegalArgumentException(property)
            }
        }
        throw IllegalStateException()
    }

    open fun toggle() {
        this.clockwise = !this.clockwise
    }

    open fun set(property: String?, value: Double) {
        when (property!!) {
            "SetLeft" -> {
                this.left = value
            }
            "SetRight" -> {
                this.right = value
            }
            "SetTop" -> {
                this.top = value
            }
            "SetBottom" -> {
                this.bottom = value
            }
            "SetHorizontalEdgeDuration" -> {
                this.horizontal = Math.max(0.001, value)
            }
            "SetVerticalEdgeDuration" -> {
                this.vertical = Math.max(0.001, value)
            }
            else -> {
                throw IllegalArgumentException(property)
            }
        }
    }

    private fun ease(t: Double): Double {
        if ("easeInOutSine".equals(this.easing)) {
            return (1.0 - Math.cos(Math.PI * t)) * 0.5
        }
        if ("easeInOutBack".equals(this.easing)) {
            val s: Double = 1.70158 * 1.525
            val x: Double = if (t < 0.5) 2.0 * t else 2.0 * t - 2.0
            return if (t < 0.5) x * x * ((s + 1.0) * x - s) / 2.0 else (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0
        }
        if ("easeInOutQuad".equals(this.easing)) {
            return if (t < 0.5) 2.0 * t * t else 1.0 - 2.0 * (1.0 - t) * (1.0 - t)
        }
        return t
    }

    open fun step(layer: GDGameLayer?, millis: Long) {
        if (this === GDRectanglePath.EMPTY) {
            return
        }
        val dx: Int = layer!!.getXP() - this.previousX
        val dy: Int = layer!!.getYP() - this.previousY
        this.left += dx.toDouble()
        this.right += dx.toDouble()
        this.top += dy.toDouble()
        this.bottom += dy.toDouble()
        val time: Double = this.duration() * this.progress
        val edge: Int = this.edge()
        var x: Double = this.left
        var y: Double = this.top
        val width: Double = this.right - this.left
        val height: Double = this.bottom - this.top
        when (edge) {
            0 -> {
                x += width * this.ease(time / this.horizontal)
            }
            1 -> {
                x = this.right
                y += height * this.ease((time - this.horizontal) / this.vertical)
            }
            2 -> {
                y = this.bottom
                x = this.right - width * this.ease((time - this.horizontal - this.vertical) / this.horizontal)
            }
            3 -> {
                y = this.bottom - height * this.ease((time - 2.0 * this.horizontal - this.vertical) / this.vertical)
            }
            else -> {
                throw IllegalStateException()
            }
        }
        this.previousX = Math.round(x).toInt()
        this.previousY = Math.round(y).toInt()
        layer!!.gdObject.setX(this.previousX)
        layer!!.gdObject.setY(this.previousY)
        layer!!.updatePosition()
        this.progress += ((if (this.clockwise) 1 else -1).toLong() * millis).toDouble() / (1000.0 * this.duration())
        this.progress -= Math.floor(this.progress)
    }

}


