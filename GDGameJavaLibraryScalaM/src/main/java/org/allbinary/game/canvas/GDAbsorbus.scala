/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject

/** Native implementation of the supplied Absorbus event functions. */
final class GDAbsorbus private() {
    import _root_.org.allbinary.game.canvas.GDAbsorbus.{*}

}

object GDAbsorbus {
    // PlaceImage divides the body's diameter by the reference orb artwork diameter.
    private val REFERENCE_DIAMETER : Float = 124f

    private def selected(candidates : ArrayList[GDGameLayer], picked : Array[GDGameLayer], slot : Int, newest : Boolean) : GDGameLayer = {
        if (((slot >= 0) && (slot < picked.length)) && candidates.contains(picked(slot))) {
            return picked(slot)
        }

        {
            val array_N87811 = picked
            var index_N87811 : Int = 0
            while (index_N87811 < array_N87811.length) {
                val candidate : GDGameLayer = array_N87811(index_N87811)
                index_N87811 += 1
                if ((candidate != null) && candidates.contains(candidate)) {
                    return candidate
                }
            }
        }
        return candidates.get((if (newest) candidates.size() - 1 else 0))
    }

    def execute(data : GDInstruction, action : String, picked : Array[GDGameLayer], sourceSlot : Int, targetSlot : Int) : Boolean = {
        val place : Boolean = action.equals("Absorbus::PlaceImage")
        val remove : Boolean = action.equals("Absorbus::RemoveWithImage")
        val sources : ArrayList[GDGameLayer] = new ArrayList()
        val targets : ArrayList[GDGameLayer] = new ArrayList()
        data.collect(data.p(1), sources)
        data.collect(data.p((if (place || remove) 2 else 3)), targets)
        if (sources.isEmpty() || targets.isEmpty()) {
            return false
        }
        val first : GDGameLayer = GDAbsorbus.selected(sources, picked, sourceSlot, place)
        if (first.isDestroyed()) {
            return false
        }
        if (remove) {
            var attached : Boolean = false

            {
                val iterator_N88716 = targets.iterator()
                while (iterator_N88716.hasNext()) {
                    val image : GDGameLayer = iterator_N88716.next().asInstanceOf[GDGameLayer]
                    if (!image.isDestroyed() && data.state.attached(image, first)) {
                        image.setDestroyed(true)
                        attached = true
                    }
                }
            }
            if (attached) {
                first.setDestroyed(true)
            }
            return attached
        }
        val second : GDGameLayer = GDAbsorbus.selected(targets, picked, targetSlot, place)
        if ((second eq first) || second.isDestroyed()) {
            return false
        }
        if (place) {
            val scale : Float = first.gdObject.width / GDAbsorbus.REFERENCE_DIAMETER
            second.gdObject.scaleX = scale
            second.gdObject.scaleY = scale
            second.setScalable()
            GDAbsorbus.center(second, first.gdObject.CenterX(), first.gdObject.CenterY())
            return true
        }
        val physics : GDPhysicsWorld = data.state.physics()
        if (!physics.ready()) {
            return false
        }
        val dx : Double = second.gdObject.CenterX() - first.gdObject.CenterX()
        val dy : Double = second.gdObject.CenterY() - first.gdObject.CenterY()
        val vx : Double = physics.velocity(first, true)
        val vy : Double = physics.velocity(first, false)
        val otherX : Double = physics.velocity(second, true)
        val otherY : Double = physics.velocity(second, false)
        if (action.equals("Absorbus::AreGoingNearer")) {
            return ((dx * (vx - otherX)) + (dy * (vy - otherY))) > 0
        }
        val diameter : Double = first.gdObject.width
        val other : Double = second.gdObject.width
        val reduced : Double = Math.max(0, (2 * Math.hypot(dx, dy)) - diameter)
        if ((reduced >= other) || (diameter <= 0)) {
            return false
        }
        val original : Double = diameter * diameter
        val transferred : Double = (other * other) - (reduced * reduced)
        val total : Double = original + transferred
        GDAbsorbus.resize(physics, first, Math.round(Math.sqrt(total)).toInt)
        GDAbsorbus.resize(physics, second, Math.round(reduced).toInt)
        physics.velocity(first, ((vx * original) + (otherX * transferred)) / total, ((vy * original) + (otherY * transferred)) / total)
        return true
    }

    private def center(layer : GDGameLayer, x : Int, y : Int) : Unit = {
        layer.setPosition((layer.getXP() + x) - layer.gdObject.CenterX(), (layer.getYP() + y) - layer.gdObject.CenterY(), layer.getZP())
        layer.updateGDObject(0)
    }

    private def resize(physics : GDPhysicsWorld, layer : GDGameLayer, size : Int) : Unit = {
        val anyType : GDObject = layer.gdObject
        val x : Int = anyType.CenterX()
        val y : Int = anyType.CenterY()
        anyType.scaleX *= size.toFloat / Math.max(1, anyType.width)
        anyType.scaleY *= size.toFloat / Math.max(1, anyType.height)
        anyType.updateSize(size, size)
        layer.updateSize()
        layer.setScalable()
        GDAbsorbus.center(layer, x, y)
        physics.resizeCircle(layer, size)
    }

}


