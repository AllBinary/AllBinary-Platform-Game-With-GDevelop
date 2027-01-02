
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import javax.microedition.lcdui.Graphics

open class GDRichText : java.lang.Object {
    companion object {
        @JvmField val NONE: GDRichText = GDRichText()

        private var renderer: GDRichText.Renderer? = GDRichText.Renderer()

        fun install(renderer: GDRichText.Renderer?) {
            GDRichText.renderer = renderer
        }

        fun rgb(value: String?): Int {
            if (value!!.startsWith("#")) {
                return java.lang.Integer.parseInt(value!!.substring(1), 16)
            }
            val first: Int = (value!! as java.lang.String).indexOf(59)
            val last: Int = (value!! as java.lang.String).lastIndexOf(59)
            if (first <= 0 || first == last) {
                throw IllegalArgumentException(value)
            }
            return ((java.lang.Integer.parseInt(value!!.substring(0, first)) shl 16) or (java.lang.Integer.parseInt(value!!.substring(first + 1, last)) shl 8)) or java.lang.Integer.parseInt(value!!.substring(last + 1))
        }

    }

    constructor() : super()

    open class Renderer : java.lang.Object {
        constructor() : super()

        open fun paint(style: GDRichText?, graphics: Graphics?, layer: GDGameLayer?, x: Int, y: Int): Boolean {
            return false
        }

    }

    @JvmField var markup: Boolean = false

    @JvmField var family: String? = "Arial"

    @JvmField var align: String? = "left"

    @JvmField var size: Int = 24

    @JvmField var fontScale: Double = 1.0

    @JvmField var fontPixels: Double = 24.0

    @JvmField var naturalWrap: Double = 0.0

    open fun refreshDimensions() {
        this.size = Math.max(1, Math.round(this.fontPixels * this.fontScale).toInt())
        this.wrap = Math.max(0, Math.round(this.naturalWrap * this.fontScale).toInt())
    }

    @JvmField var wrap: Int = 0

    @JvmField var color: Int = 16777215

    @JvmField var outline: Int = 0

    @JvmField var outlineWidth: Int = 0

    @JvmField var shadow: Boolean = false

    @JvmField var shadowColor: Int = 0

    @JvmField var distance: Int = 0

    @JvmField var direction: Double = 0.0

    @JvmField var drawnLines: Int = 0

    @JvmField var drawnStyles: Int = 0

    open fun configure(font: String?, alignment: String?, fontSize: Int, color: Int, width: Int) {
        this.markup = true
        this.family = font
        this.align = alignment
        this.size = fontSize
        this.fontPixels = fontSize.toDouble()
        this.naturalWrap = width.toDouble()
        this.color = color
        this.wrap = width
    }

    open fun configureOutlined(alignment: String?, fontSize: Int, color: Int, width: Int, strokeColor: String?, strokeWidth: Int) {
        this.configure(this.family, alignment, fontSize, color, width)
        this.markup = false
        this.outline = GDRichText.rgb(strokeColor)
        this.outlineWidth = strokeWidth
    }

    open fun paint(graphics: Graphics?, layer: GDGameLayer?, x: Int, y: Int): Boolean {
        return GDRichText.renderer!!.paint(this, graphics, layer, x, y)
    }

}


