/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.lcdui.Graphics

/** Text properties used by BBText and label-effect events. */
final class GDRichText {
    import _root_.org.allbinary.game.layer.GDRichText.{NONE as _, *}
    def NONE : GDRichText = _root_.org.allbinary.game.layer.GDRichText.NONE

    var markup : Boolean = scala.compiletime.uninitialized

    var family : String = "Arial"

    var align : String = "left"

    var size : Int = 24

    var fontScale : Double = 1

    var fontPixels : Double = 24

    var naturalWrap : Double = scala.compiletime.uninitialized

    var wrap : Int = scala.compiletime.uninitialized

    var color : Int = 0xffffff

    var outline : Int = scala.compiletime.uninitialized

    var outlineWidth : Int = scala.compiletime.uninitialized

    var shadow : Boolean = scala.compiletime.uninitialized

    var shadowColor : Int = scala.compiletime.uninitialized

    var distance : Int = scala.compiletime.uninitialized

    var direction : Double = scala.compiletime.uninitialized

    var drawnLines : Int = scala.compiletime.uninitialized

    var drawnStyles : Int = scala.compiletime.uninitialized

    def refreshDimensions() : Unit = {
        this.size = Math.max(1, Math.round(this.fontPixels * this.fontScale).toInt)
        this.wrap = Math.max(0, Math.round(this.naturalWrap * this.fontScale).toInt)
    }

    def configure(font : String, alignment : String, fontSize : Int, color : Int, width : Int) : Unit = {
        this.markup = true
        this.family = font
        this.align = alignment
        this.size = fontSize
        this.fontPixels = fontSize
        this.naturalWrap = width
        this.color = color
        this.wrap = width
    }

    def configureOutlined(alignment : String, fontSize : Int, color : Int, width : Int, strokeColor : String, strokeWidth : Int) : Unit = {
        this.configure(this.family, alignment, fontSize, color, width)
        this.markup = false
        this.outline = GDRichText.rgb(strokeColor)
        this.outlineWidth = strokeWidth
    }

    def paint(graphics : Graphics, layer : GDGameLayer, x : Int, y : Int) : Boolean = {
        return GDRichText.renderer.paint(this, graphics, layer, x, y)
    }

}

object GDRichText {
    class Renderer {

        def paint(style : GDRichText, graphics : Graphics, layer : GDGameLayer, x : Int, y : Int) : Boolean = {
            return false
        }

    }

    val NONE : GDRichText = new GDRichText()

    private var renderer : Renderer = new Renderer()

    def install(renderer : Renderer) : Unit = {
        GDRichText.renderer = renderer
    }

    def rgb(value : String) : Int = {
        if (value.startsWith("#")) {
            return Integer.parseInt(value.substring(1), 16)
        }
        val first : Int = value.indexOf(';')
        val last : Int = value.lastIndexOf(';')
        if ((first <= 0) || (first == last)) {
            throw new IllegalArgumentException(value)
        }
        return ((Integer.parseInt(value.substring(0, first)) << 16) | (Integer.parseInt(value.substring(first + 1, last)) << 8)) | Integer.parseInt(value.substring(last + 1))
    }

}


