
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject

open class GDAbsorbus : java.lang.Object {
    companion object {
        private val REFERENCE_DIAMETER: Float = 124.0f

        private fun selected(candidates: ArrayList<GDGameLayer?>?, picked: Array<GDGameLayer?>?, slot: Int, newest: Boolean): GDGameLayer? {
            if (slot >= 0 && slot < picked!!.size && candidates!!.contains(picked!![slot])) {
                return picked!![slot]
            }
            for (candidate in picked!!) {
                if (candidate != null && candidates!!.contains(candidate)) {
                    return candidate
                }
            }
            return candidates!!.get(if (newest) candidates!!.size - 1 else 0)
        }

        fun execute(data: GDInstruction?, action: String?, picked: Array<GDGameLayer?>?, sourceSlot: Int, targetSlot: Int): Boolean {
            val place: Boolean = action!!.equals("Absorbus::PlaceImage")
            val remove: Boolean = action!!.equals("Absorbus::RemoveWithImage")
            val sources: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
            val targets: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()
            data!!.collect(data!!.p(1), sources)
            data!!.collect(data!!.p(if (place || remove) 2 else 3), targets)
            if (sources.isEmpty() || targets.isEmpty()) {
                return false
            }
            val first: GDGameLayer? = GDAbsorbus.selected(sources, picked, sourceSlot, place)
            if (first!!.isDestroyed()) {
                return false
            }
            if (remove) {
                var attached: Boolean = false
                for (image in targets) {
                    if (!image!!.isDestroyed() && data!!.state!!.attached(image, first)) {
                        image!!.setDestroyed(true)
                        attached = true
                    }
                }
                if (attached) {
                    first!!.setDestroyed(true)
                }
                return attached
            }
            val second: GDGameLayer? = GDAbsorbus.selected(targets, picked, targetSlot, place)
            if (second === first || second!!.isDestroyed()) {
                return false
            }
            if (place) {
                val scale: Float = first!!.gdObject.width.toFloat() / GDAbsorbus.REFERENCE_DIAMETER
                second!!.gdObject.scaleX = scale
                second!!.gdObject.scaleY = scale
                second!!.setScalable()
                GDAbsorbus.center(second, first!!.gdObject.CenterX(), first!!.gdObject.CenterY())
                return true
            }
            val physics: GDPhysicsWorld? = data!!.state!!.physics()
            if (!physics!!.ready()) {
                return false
            }
            val dx: Double = (second!!.gdObject.CenterX() - first!!.gdObject.CenterX()).toDouble()
            val dy: Double = (second!!.gdObject.CenterY() - first!!.gdObject.CenterY()).toDouble()
            val vx: Double = physics!!.velocity(first, true)
            val vy: Double = physics!!.velocity(first, false)
            val otherX: Double = physics!!.velocity(second, true)
            val otherY: Double = physics!!.velocity(second, false)
            if (action!!.equals("Absorbus::AreGoingNearer")) {
                return dx * (vx - otherX) + dy * (vy - otherY) > 0.0
            }
            val diameter: Double = first!!.gdObject.width.toDouble()
            val other: Double = second!!.gdObject.width.toDouble()
            val reduced: Double = Math.max(0.0, 2.0 * Math.hypot(dx, dy) - diameter)
            if (reduced >= other || diameter <= 0.0) {
                return false
            }
            val original: Double = diameter * diameter
            val transferred: Double = other * other - reduced * reduced
            val total: Double = original + transferred
            GDAbsorbus.resize(physics, first, Math.round(Math.sqrt(total)).toInt())
            GDAbsorbus.resize(physics, second, Math.round(reduced).toInt())
            physics!!.velocity(first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total)
            return true
        }

        private fun center(layer: GDGameLayer?, x: Int, y: Int) {
            layer!!.setPosition(layer!!.getXP() + x - layer!!.gdObject.CenterX(), layer!!.getYP() + y - layer!!.gdObject.CenterY(), layer!!.getZP())
            layer!!.updateGDObject(0L)
        }

        private fun resize(physics: GDPhysicsWorld?, layer: GDGameLayer?, size: Int) {
            val anyType: GDObject = layer!!.gdObject
            val x: Int = anyType.CenterX()
            val y: Int = anyType.CenterY()
            anyType.scaleX *= size.toFloat() / Math.max(1, anyType.width).toFloat()
            anyType.scaleY *= size.toFloat() / Math.max(1, anyType.height).toFloat()
            anyType.updateSize(size, size)
            layer!!.updateSize()
            layer!!.setScalable()
            GDAbsorbus.center(layer, x, y)
            physics!!.resizeCircle(layer, size)
        }

    }

    private constructor() : super() {
    }

}


