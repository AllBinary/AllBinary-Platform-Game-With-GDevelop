
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import org.allbinary.game.canvas.GDProjectEditor
import javax.microedition.lcdui.Graphics
import org.allbinary.layer.Layer

open class GDRenderView : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDRenderView = GDRenderView()

    }

    constructor() : super()

    private var layers: AllBinaryGameLayerManager? = AllBinaryGameLayerManager.getNullInstance()

    @JvmField var left: Int = 0

    @JvmField var top: Int = 0

    private var width: Int = 0

    private var height: Int = 0

    private var excluded: String? = ""

    private var projectPart: String? = ""

    open fun showProject(part: String?, width: Int, height: Int) {
        this.width = width
        this.height = height
        this.projectPart = part
    }

    open fun capture(layers: AllBinaryGameLayerManager?, left: Int, top: Int, width: Int, height: Int, excluded: String?) {
        this.layers = layers
        this.left = left
        this.top = top
        this.width = width
        this.height = height
        this.excluded = excluded
    }

    open fun paint(graphics: Graphics?, x: Int, y: Int, width: Int, height: Int): Boolean {
        if (this.projectPart!!.length > 0) {
            val color: Int = graphics!!.getColor()
            GDProjectEditor.getInstance()!!.paintPart(graphics, this.projectPart, x, y, this.width, this.height)
            graphics!!.setColor(color)
            return true
        }
        if (this.width <= 0 || this.height <= 0 || width <= 0 || height <= 0) {
            return false
        }
        val clipX: Int = graphics!!.getClipX()
        val clipY: Int = graphics!!.getClipY()
        val clipW: Int = graphics!!.getClipWidth()
        val clipH: Int = graphics!!.getClipHeight()
        if (x >= clipX + clipW || y >= clipY + clipH || x + width <= clipX || y + height <= clipY) {
            return true
        }
        val projection: GDCameraProjection? = GDCameraProjection.getInstance()
        val saved: Int = projection!!.clipViewport(graphics, x, y, width, height)
        var mapped: Boolean = false
        try {
            mapped = projection!!.viewport(graphics, x, y, width.toFloat() / this.width.toFloat(), height.toFloat() / this.height.toFloat())
            if (!mapped) {
                return false
            }
            var i: Int = this.layers!!.getSize() - 1
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i--
                }
                if (!(i >= 0)) {
                    break
                }
                if (!(this.layers!!.getLayerAt(i) is GDGameLayer)) {
                    continue
                }
                val item: GDGameLayer = this.layers!!.getLayerAt(i) as GDGameLayer
                if (!item.isVisible() || item.isDestroyed() || item.renderView !== GDRenderView.EMPTY || this.excluded!!.equals(item.gdObject.name)) {
                    continue
                }
                item.paintView(graphics!!, this.left, this.top, true)
            }
        } finally {
            if (mapped) {
                projection!!.transform(graphics, 1.0)
            }
            projection!!.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH)
        }
        return true
    }

}


