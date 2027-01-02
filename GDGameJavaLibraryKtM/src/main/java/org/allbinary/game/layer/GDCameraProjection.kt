
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import org.allbinary.util.BasicArrayList
import javax.microedition.lcdui.Graphics
import org.allbinary.animation.IndexedAnimation

open class GDCameraProjection : java.lang.Object {
    companion object {
        private var instance: GDCameraProjection? = GDCameraProjection()

        fun getInstance(): GDCameraProjection? {
            return GDCameraProjection.instance
        }

        fun install(projection: GDCameraProjection?) {
            GDCameraProjection.instance = projection
        }

    }

    constructor() : super()

    open fun prepareSprite(animation: IndexedAnimation?) {
    }

    open fun beginOpacity(graphics: Graphics?, fraction: Float): Float {
        return 1.0f
    }

    open fun endOpacity(graphics: Graphics?, previous: Float) {
    }

    open fun textBackdrop(layer: GDGameLayer?, resource: String?) {
    }

    open fun labelButtons(buttons: BasicArrayList?) {
    }

    open fun beginLighting(graphics: Graphics?): Graphics? {
        return graphics
    }

    open fun finishLighting(screen: Graphics?, scene: Graphics?) {
    }

    open fun publishFrame(scene: Graphics?) {
    }

    open fun readFrame(graphics: Graphics?, pixels: IntArray?, width: Int, height: Int): Boolean {
        return false
    }

    open fun clipViewport(graphics: Graphics?, x: Int, y: Int, width: Int, height: Int): Int {
        graphics!!.clipRect(x, y, width, height)
        return 0
    }

    open fun restoreViewport(graphics: Graphics?, saved: Int, x: Int, y: Int, width: Int, height: Int) {
        graphics!!.setClip(x, y, width, height)
    }

    open fun viewport(graphics: Graphics?, x: Int, y: Int, scaleX: Float, scaleY: Float): Boolean {
        return false
    }

    open fun supportsSliderRotation(): Boolean {
        return false
    }

    open fun rotateSlider(graphics: Graphics?, zoom: Double, angle: Int, centerX: Int, centerY: Int) {
    }

    open fun supportsWidthScale(): Boolean {
        return false
    }

    open fun scaleWidth(graphics: Graphics?, widthScale: Float, originX: Int): Graphics? {
        return graphics
    }

    open fun reflect(graphics: Graphics?, zoom: Double, y: Int, height: Int) {
        this.transform(graphics, zoom)
    }

    open fun transform(graphics: Graphics?, zoom: Double) {
    }

}


