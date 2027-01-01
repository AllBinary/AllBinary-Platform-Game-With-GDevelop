/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.canvas.GDProjectEditor

/** Render a camera snapshot into the bounds of an existing sprite at its own draw order. */
final class GDRenderView {
    import _root_.org.allbinary.game.layer.GDRenderView.{EMPTY as _, *}
    def EMPTY : GDRenderView = _root_.org.allbinary.game.layer.GDRenderView.EMPTY

    private var layers : AllBinaryGameLayerManager = AllBinaryGameLayerManager.getNullInstance()

    var left : Int = scala.compiletime.uninitialized

    var top : Int = scala.compiletime.uninitialized

    private var width : Int = scala.compiletime.uninitialized

    private var height : Int = scala.compiletime.uninitialized

    private var excluded : String = ""

    private var projectPart : String = ""

    /** Shows a part of the project editor in this size instead of a camera snapshot. */
    def showProject(part : String, width : Int, height : Int) : Unit = {
        this.width = width
        this.height = height
        this.projectPart = part
    }

    def capture(layers : AllBinaryGameLayerManager, left : Int, top : Int, width : Int, height : Int, excluded : String) : Unit = {
        this.layers = layers
        this.left = left
        this.top = top
        this.width = width
        this.height = height
        this.excluded = excluded
    }

    def paint(graphics : Graphics, x : Int, y : Int, width : Int, height : Int) : Boolean = {
        if (this.projectPart.length() > 0) {
            val color : Int = graphics.getColor()
            GDProjectEditor.getInstance().paintPart(graphics, this.projectPart, x, y, this.width, this.height)
            graphics.setColor(color)
            return true
        }
        if ((((this.width <= 0) || (this.height <= 0)) || (width <= 0)) || (height <= 0)) {
            return false
        }
        val clipX : Int = graphics.getClipX()
        val clipY : Int = graphics.getClipY()
        val clipW : Int = graphics.getClipWidth()
        val clipH : Int = graphics.getClipHeight()
        if ((((x >= (clipX + clipW)) || (y >= (clipY + clipH))) || ((x + width) <= clipX)) || ((y + height) <= clipY)) {
            return true
        }
        val projection : GDCameraProjection = GDCameraProjection.getInstance()
        val saved : Int = projection.clipViewport(graphics, x, y, width, height)
        var mapped : Boolean = false
        try {
            mapped = projection.viewport(graphics, x, y, width.toFloat / this.width, height.toFloat / this.height)
            if (!mapped) {
                return false
            }

            {
                var i : Int = this.layers.getSize() - 1
                while (i >= 0) {
                    scala.util.boundary { (continue_N80923 : scala.util.boundary.Label[Unit]) ?=>
                        if (!(this.layers.getLayerAt(i).isInstanceOf[GDGameLayer])) {
                            scala.util.boundary.break()(using continue_N80923)
                        }
                        val item : GDGameLayer = this.layers.getLayerAt(i).asInstanceOf[GDGameLayer]
                        if (((!item.isVisible() || item.isDestroyed()) || (item.renderView ne GDRenderView.EMPTY)) || this.excluded.equals(item.gdObject.name)) {
                            scala.util.boundary.break()(using continue_N80923)
                        }
                        item.paintView(graphics, this.left, this.top, true)
                    }
                    i -= 1
                }
            }
        } finally {
            if (mapped) {
                projection.transform(graphics, 1.0)
            }
            projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH)
        }
        return true
    }

}

object GDRenderView {
    val EMPTY : GDRenderView = new GDRenderView()

}


