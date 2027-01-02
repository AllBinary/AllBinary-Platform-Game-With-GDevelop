
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.Arrays
import javax.microedition.lcdui.Graphics

open class GDFlashTransition : java.lang.Object {
    companion object {
        @JvmField val NONE: Array<GDFlashTransition?> = arrayOfNulls<GDFlashTransition>(0)

    }

    private var clock: GDInstructionState? = null

    private var start: Long = 0L

    private var duration: Long = 0L

    private var color: Int = 0

    private var opacity: Int = 0

    private var type: String? = null

    private var direction: String? = null

    private var row: IntArray? = IntArray(0)

    constructor(clock: GDInstructionState?, color: Int, seconds: Double, type: String?, direction: String?, opacity: Int) : super() {
        this.clock = clock
        this.start = clock!!.sceneTime()
        this.duration = Math.max(0L, Math.round(seconds * 1000.0))
        this.color = color and 16777215
        this.opacity = if (opacity <= 0) 255 else Math.min(255, opacity)
        this.type = if (type!!.isEmpty()) "Flash" else type
        this.direction = direction
    }

    open fun ended(): Boolean {
        return this.clock!!.sceneTime() - this.start >= this.duration
    }

    open fun progress(): Double {
        val elapsed: Long = Math.max(0L, this.clock!!.sceneTime() - this.start)
        val t: Double = if (this.duration == 0L) 1.0 else Math.min(1.0, elapsed.toDouble() / this.duration.toDouble())
        if (this.direction!!.equals("Backward")) {
            return 1.0 - t
        }
        if (this.direction!!.equals("Both")) {
            return Math.min(2.0 * t, 2.0 * (1.0 - t))
        }
        return t
    }

    open fun paint(graphics: Graphics?) {
        val progress: Double = this.progress()
        if (progress <= 0.0) {
            return
        }
        val left: Int = graphics!!.getClipX()
        val top: Int = graphics!!.getClipY()
        val width: Int = graphics!!.getClipWidth()
        val height: Int = graphics!!.getClipHeight()
        if (width <= 0 || height <= 0) {
            return
        }
        val alpha: Int = if (this.type!!.equals("Flash")) Math.round(progress * this.opacity.toDouble()).toInt() else this.opacity
        if (alpha == 0) {
            return
        }
        val w: Int = if (this.type!!.equals("Horizontal")) Math.round(progress * width.toDouble()).toInt() else width
        val h: Int = if (this.type!!.equals("Vertical")) Math.round(progress * height.toDouble()).toInt() else height
        if (w == 0 || h == 0) {
            return
        }
        val circle: Boolean = this.type!!.equals("Circular") && progress < 1.0
        val radius: Int = Math.ceil((Math.hypot(width.toDouble(), height.toDouble()) * 0.5 + 1.0) * progress).toInt()
        if (alpha == 255) {
            val original: Int = graphics!!.getColor()
            try {
                graphics!!.setColor(-16777216 or this.color)
                if (circle) {
                    graphics!!.fillArc(left + width / 2 - radius, top + height / 2 - radius, radius * 2, radius * 2, 0, 360)
                } else {
                    graphics!!.fillRect(left, top, w, h)
                }
            } finally {
                graphics!!.setColor(original)
            }
            return
        }
        if (this.row!!.size < w) {
            this.row = IntArray(w)
        }
        Arrays.fill(this.row, (alpha shl 24) or this.color)
        var y: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                y++
            }
            if (!(y < h)) {
                break
            }
            var inset: Int = 0
            if (circle) {
                val dy: Int = y - height / 2
                if (Math.abs(dy) >= radius) {
                    continue
                }
                val half: Int = Math.sqrt(radius.toDouble() * radius.toDouble() - dy.toDouble() * dy.toDouble()).toInt()
                inset = Math.max(0, width / 2 - half)
            }
            graphics!!.drawRGB(this.row!!, 0, w, left + inset, top + y, w - 2 * inset, 1, true)
        }
    }

}


