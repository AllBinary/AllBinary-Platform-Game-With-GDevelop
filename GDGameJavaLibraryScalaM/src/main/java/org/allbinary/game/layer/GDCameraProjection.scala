/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.animation.IndexedAnimation
import _root_.org.allbinary.util.BasicArrayList

class GDCameraProjection {
    import _root_.org.allbinary.game.layer.GDCameraProjection.{*}

    def prepareSprite(animation : IndexedAnimation) : Unit = {
    }

    def beginOpacity(graphics : Graphics, fraction : Float) : Float = {
        return 1.0f
    }

    def endOpacity(graphics : Graphics, previous : Float) : Unit = {
    }

    def textBackdrop(layer : GDGameLayer, resource : String) : Unit = {
    }

    def labelButtons(buttons : BasicArrayList) : Unit = {
    }

    def beginLighting(graphics : Graphics) : Graphics = {
        return graphics
    }

    def finishLighting(screen : Graphics, scene : Graphics) : Unit = {
    }

    def publishFrame(scene : Graphics) : Unit = {
    }

    def readFrame(graphics : Graphics, pixels : Array[Int], width : Int, height : Int) : Boolean = {
        return false
    }

    def clipViewport(graphics : Graphics, x : Int, y : Int, width : Int, height : Int) : Int = {
        graphics.clipRect(x, y, width, height)
        return 0
    }

    def restoreViewport(graphics : Graphics, saved : Int, x : Int, y : Int, width : Int, height : Int) : Unit = {
        graphics.setClip(x, y, width, height)
    }

    def viewport(graphics : Graphics, x : Int, y : Int, scaleX : Float, scaleY : Float) : Boolean = {
        return false
    }

    def supportsSliderRotation() : Boolean = {
        return false
    }

    def rotateSlider(graphics : Graphics, zoom : Double, angle : Int, centerX : Int, centerY : Int) : Unit = {
    }

    def supportsWidthScale() : Boolean = {
        return false
    }

    def scaleWidth(graphics : Graphics, widthScale : Float, originX : Int) : Graphics = {
        return graphics
    }

    def reflect(graphics : Graphics, zoom : Double, y : Int, height : Int) : Unit = {
        this.transform(graphics, zoom)
    }

    def transform(graphics : Graphics, zoom : Double) : Unit = {
    }

}

object GDCameraProjection {
    private var instance : GDCameraProjection = new GDCameraProjection()

    def getInstance() : GDCameraProjection = {
        return GDCameraProjection.instance
    }

    def install(projection : GDCameraProjection) : Unit = {
        GDCameraProjection.instance = projection
    }

}


