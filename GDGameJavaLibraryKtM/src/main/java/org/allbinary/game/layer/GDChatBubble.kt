
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import javax.microedition.lcdui.Font
import javax.microedition.lcdui.Graphics

open class GDChatBubble : java.lang.Object {
    companion object {
        @JvmField val NONE: GDChatBubble = GDChatBubble("255;255;255", "")

    }

    private var background: Int = 0

    private var tag: Int = 0

    private var message: String? = ""

    private var title: String? = ""

    private var lines: Array<String?>? = arrayOfNulls<String>(0)

    private var x: Int = 0

    private var y: Int = 0

    private var width: Int = 0

    private var height: Int = 0

    constructor(background: String?, tag: String?) : super() {
        this.background = GDRichText.rgb(background)
        this.tag = if (tag!!.isEmpty()) this.background else GDRichText.rgb(tag)
    }

    open fun update(x: Int, y: Int, message: String?, title: String?) {
        this.x = x
        this.y = y
        this.title = title
        if (!this.message!!.equals(message)) {
            this.message = message
            this.lines = (message!! as java.lang.String).split("\n", -1)
        }
    }

    private val style: GDRichText = GDRichText()

    private val nameStyle: GDRichText = GDRichText()

    private var nameLayers: Array<GDGameLayer?>? = arrayOfNulls<GDGameLayer>(0)

    open fun nameLayer(layer: GDGameLayer?) {
        if (this.nameLayers!!.size == 0 || this.nameLayers!![0] !== layer) {
            this.nameLayers = arrayOf<GDGameLayer?>(layer)
        }
    }

    private var pixels: IntArray? = IntArray(0)

    private var heading: IntArray? = IntArray(0)

    open fun paint(graphics: Graphics?, layer: GDGameLayer?) {
        this.style.size = if (this.lines!!.size > 4) 16 else 20
        this.style.color = 0
        val w: Int = Math.max(100, layer!!.gdObject.width + 48)
        val h: Int = Math.max(60, layer!!.gdObject.height + 36)
        val px: Int = this.x - 32
        val py: Int = this.y - 24 - h
        if (w != this.width || h != this.height) {
            this.width = w
            this.height = h
            this.pixels = IntArray(w * (h + 24))
            var row: Int = 0
            while (row < h + 24) {
                val radius: Int = Math.max(0, 10 - Math.min(row, h - 1 - row))
                val inset: Int = if (row < h) 10 - Math.sqrt((100 - radius * radius).toDouble()).toInt() else 0
                val start: Int = if (row < h) inset else 32
                val end: Int = if (row < h) w - inset else 32 + h + 24 - row
                var col: Int = start
                while (col < end) {
                    this.pixels!![row * w + col] = -16777216 or this.background
                    col++
                }
                row++
            }
        }
        graphics!!.drawRGB(this.pixels!!, 0, w, px, py, w, h + 24, true)
        if (!this.title!!.isEmpty()) {
            val labelWidth: Int = 15 + this.title!!.length * 10
            if (this.heading!!.size != labelWidth * 24) {
                this.heading = IntArray(labelWidth * 24)
                var i: Int = 0
                while (i < this.heading!!.size) {
                    this.heading!![i] = -16777216 or this.tag
                    i++
                }
            }
            graphics!!.drawRGB(this.heading!!, 0, labelWidth, px - 3, py - 15, labelWidth, 24, true)
            if (this.nameLayers!!.size != 0) {
                this.nameStyle.size = 15
                this.nameStyle.color = 16777215
                this.nameStyle.paint(graphics, this.nameLayers!![0], px + 4, py - 12)
            }
        }
        if (!this.style.paint(graphics, layer, px + 24, py + 18)) {
            this.fallback(graphics)
        }
    }

    private fun fallback(graphics: Graphics?) {
        val font: Font? = graphics!!.getFont()
        val row: Int = font!!.getHeight()
        var longest: Int = font!!.stringWidth(this.title)
        for (line in this.lines!!) {
            longest = Math.max(longest, font!!.stringWidth(line))
        }
        val left: Int = this.x - 32
        val top: Int = this.y - 24 - this.height
        val previous: Int = graphics!!.getColor()
        graphics!!.setColor(this.background)
        graphics!!.fillRoundRect(left, top, longest + 48, row * this.lines!!.size + 36, 20, 20)
        var index: Int = 0
        while (index < 25) {
            graphics!!.drawLine(this.x, this.y - index, this.x + index, this.y - index)
            index++
        }
        graphics!!.setColor(0)
        var index_1: Int = 0
        while (index_1 < this.lines!!.size) {
            graphics!!.drawString(this.lines!![index_1]!!, left + 24, top + 18 + index_1 * row, Graphics.LEFT or Graphics.TOP)
            index_1++
        }
        if (!this.title!!.isEmpty()) {
            graphics!!.setColor(this.tag)
            graphics!!.fillRoundRect(left - 3, top - row / 2, font!!.stringWidth(this.title) + 16, row + 6, 10, 10)
            graphics!!.setColor(16777215)
            graphics!!.drawString(this.title!!, left + 4, top - row / 2 + 3, Graphics.LEFT or Graphics.TOP)
        }
        graphics!!.setColor(previous)
    }

}


