
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import javax.microedition.lcdui.Graphics
import javax.microedition.lcdui.Image

open class GDLevelSelector : java.lang.Object {
    companion object {
        @JvmField val NONE: GDLevelSelector = GDLevelSelector()

    }

    private var positions: IntArray? = null

    private var total: Int = 0

    private var slots: Int = 0

    private var atlas: Array<Image?>? = null

    private var showStars: Boolean = false

    private var stars: Array<Any?>? = arrayOfNulls<Any>(0)

    @JvmField var unlocked: Int = 0

    @JvmField var chosen: Int = 0

    @JvmField var page: Int = 0

    private constructor() : super() {
        this.positions = IntArray(0)
        this.total = 0
        this.slots = 0
        this.atlas = arrayOfNulls<Image>(0)
        this.showStars = false
    }

    constructor(resource: String?, count: Int, available: Int, showStars: Boolean, positions: IntArray?) : super() {
        this.positions = positions
        this.total = count
        this.unlocked = available
        this.slots = positions!!.size / 2 - 3
        this.showStars = showStars
        this.atlas = arrayOf<Image?>(GDWorldImage.load(resource))
    }

    open fun setStars(values: Array<Any?>?) {
        this.stars = values
    }

    open fun goToLevel(level: Int) {
        if (this.slots > 0) {
            this.page = Math.max(0, Math.min(level, this.total) - 1) / this.slots
        }
    }

    open fun click(x: Int, y: Int) {
        var i: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < this.slots + 2)) {
                break
            }
            val dx: Int = x - this.positions!![i * 2]
            val dy: Int = y - this.positions!![i * 2 + 1]
            val size: Int = if (i < this.slots) 96 else 64
            if (dx < 0 || dy < 0 || dx >= size || dy >= size) {
                continue
            }
            if (i == this.slots) {
                this.page = Math.max(0, this.page - 1)
            } else if (i > this.slots) {
                if ((this.page + 1) * this.slots < this.total) {
                    this.page++
                }
            } else {
                val level: Int = this.page * this.slots + i + 1
                if (level <= this.unlocked && level <= this.total) {
                    this.chosen = level
                }
            }
            return
        }
    }

    private fun region(graphics: Graphics?, index: Int, width: Int, height: Int, x: Int, y: Int) {
        graphics!!.drawRegion(this.atlas!![0]!!, index % 10 * 96, index / 10 * 96, width, height, 0, x, y, Graphics.TOP or Graphics.LEFT)
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int) {
        var i: Int = 0
        while (i < this.slots) {
            val level: Int = this.page * this.slots + i + 1
            if (level > this.total) {
                break
            }
            val left: Int = x + this.positions!![2 * i]
            val top: Int = y + this.positions!![2 * i + 1]
            this.region(graphics, (if (level <= this.unlocked) level else 0), 96, 96, left, top)
            if (this.showStars) {
                val score: Int = if (level <= this.stars!!.size && this.stars!![level - 1] is Number) (this.stars!![level - 1] as Number?)!!.toInt() else 0
                this.region(graphics, this.total + 1 + Math.max(0, Math.min(3, score)), 91, 35, left + 2, top + 98)
            }
            i++
        }
        if (this.total > this.slots) {
            this.region(graphics, this.total + 7 + this.page, 96, 40, x + this.positions!![this.positions!!.size - 2], y + this.positions!![this.positions!!.size - 1])
            var i_1: Int = 0
            while (i_1 < 2) {
                val offset: Int = 2 * (this.slots + i_1)
                this.region(graphics, this.total + 5 + i_1, 64, 64, x + this.positions!![offset], y + this.positions!![offset + 1])
                i_1++
            }
        }
    }

}


