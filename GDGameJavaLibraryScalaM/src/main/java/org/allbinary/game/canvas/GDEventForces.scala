/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.WeakHashMap
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.util.BasicArrayList

/** Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. */
final class GDEventForces {
    import _root_.org.allbinary.game.canvas.GDEventForces.{*}

    private val motions : WeakHashMap[GDObject, Motion] = new WeakHashMap()

    def setVelocity(layer : GDGameLayer, x : Double, y : Double) : Unit = {
        val motion : Motion = new Motion()
        motion.vx = x
        motion.vy = y
        this.motions.put(layer.gdObject, motion)
    }

    def add(layer : GDGameLayer, degrees : Double, speed : Double) : Unit = {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new Motion())
        }
        val motion : Motion = this.motions.get(layer.gdObject)
        motion.vx += Math.cos(Math.toRadians(degrees)) * speed
        motion.vy += Math.sin(Math.toRadians(degrees)) * speed
    }

    def speed(layer : GDGameLayer) : Double = {
        if (!this.motions.containsKey(layer.gdObject)) {
            return 0
        }
        val motion : Motion = this.motions.get(layer.gdObject)
        return Math.hypot(motion.vx, motion.vy)
    }

    def angle(layer : GDGameLayer) : Double = {
        if (!this.motions.containsKey(layer.gdObject)) {
            return layer.gdObject.ForceAngle()
        }
        val motion : Motion = this.motions.get(layer.gdObject)
        return (360 + Math.toDegrees(Math.atan2(motion.vy, motion.vx))) % 360
    }

    def reflectNormal(layer : GDGameLayer, nx : Double, ny : Double) : Unit = {
        if (!this.motions.containsKey(layer.gdObject)) {
            return
        }
        val motion : Motion = this.motions.get(layer.gdObject)
        val dot : Double = (motion.vx * nx) + (motion.vy * ny)
        if (dot >= 0) {
            return
        }
        motion.vx -= (2 * dot) * nx
        motion.vy -= (2 * dot) * ny
        motion.xFraction = 0
        motion.yFraction = 0
    }

    def reflect(layer : GDGameLayer, horizontal : Boolean, sign : Int) : Unit = {
        if (!this.motions.containsKey(layer.gdObject)) {
            return
        }
        val motion : Motion = this.motions.get(layer.gdObject)
        if (horizontal) {
            motion.vx = sign * Math.abs(motion.vx)
            motion.xFraction = 0
        } else {
            motion.vy = sign * Math.abs(motion.vy)
            motion.yFraction = 0
        }
    }

    def stop(layer : GDGameLayer) : Unit = {
        this.motions.remove(layer.gdObject)
        layer.StopForce()
    }

    def impulse(layer : GDGameLayer, degrees : Double, speed : Double, elapsed : Long) : Unit = {
        if ((elapsed <= 0) || layer.isDestroyed()) {
            return
        }
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new Motion())
        }
        val motion : Motion = this.motions.get(layer.gdObject)
        val distance : Double = (speed * elapsed) / 1000.0
        this.advance(layer, motion, Math.cos(Math.toRadians(degrees)) * distance, Math.sin(Math.toRadians(degrees)) * distance, elapsed)
    }

    def component(layer : GDGameLayer, horizontal : Boolean, frame : Long) : Double = {
        val motion : Motion = this.motions.get(layer.gdObject)
        if (motion == null) {
            return 0
        }
        val base : Double = (if (horizontal) motion.vx else motion.vy)
        if (motion.impulseFrame != frame) {
            return base
        }
        return base + ((if (horizontal) motion.frameX else motion.frameY))
    }

    def impulseXY(layer : GDGameLayer, vx : Double, vy : Double, elapsed : Long) : Unit = {
        this.moveBy(layer, (vx * elapsed) / 1000.0, (vy * elapsed) / 1000.0, elapsed)
    }

    def impulseXY(layer : GDGameLayer, vx : Double, vy : Double, elapsed : Long, frame : Long) : Unit = {
        this.impulseXY(layer, vx, vy, elapsed)
        val motion : Motion = this.motions.get(layer.gdObject)
        if (motion.impulseFrame != frame) {
            motion.frameX = 0
            motion.frameY = 0
            motion.impulseFrame = frame
        }
        motion.frameX += vx
        motion.frameY += vy
    }

    def moveBy(layer : GDGameLayer, dx : Double, dy : Double, elapsed : Long) : Unit = {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new Motion())
        }
        this.advance(layer, this.motions.get(layer.gdObject), dx, dy, elapsed)
    }

    def rotate(layer : GDGameLayer, degrees : Double) : Unit = {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, new Motion())
        }
        val motion : Motion = this.motions.get(layer.gdObject)
        motion.angleFraction += degrees
        val turn : Int = Math.round(motion.angleFraction).toInt
        motion.angleFraction -= turn
        if (turn != 0) {
            layer.gdObject.setAngle((layer.gdObject.Angle() + turn).toShort, layer)
        }
    }

    private def advance(layer : GDGameLayer, motion : Motion, x : Double, y : Double, elapsed : Long) : Unit = {
        motion.xFraction += x
        motion.yFraction += y
        val dx : Int = Math.round(motion.xFraction).toInt
        val dy : Int = Math.round(motion.yFraction).toInt
        motion.xFraction -= dx
        motion.yFraction -= dy
        layer.setPosition(layer.getXP() + dx, layer.getYP() + dy, layer.getZP())
        layer.updateGDObject(elapsed)
    }

    def step(layers : BasicArrayList, elapsed : Long) : Unit = {
        if (elapsed <= 0) {
            return
        }

        {
            var i : Int = 0
            while (i < layers.size()) {
                scala.util.boundary { (continue_N85351 : scala.util.boundary.Label[Unit]) ?=>
                    val layer : GDGameLayer = layers.get(i).asInstanceOf[GDGameLayer]
                    if (!this.motions.containsKey(layer.gdObject) || layer.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N85351)
                    }
                    val motion : Motion = this.motions.get(layer.gdObject)
                    this.advance(layer, motion, (motion.vx * elapsed) / 1000.0, (motion.vy * elapsed) / 1000.0, elapsed)
                }
                i += 1
            }
        }
    }

    def reset() : Unit = {
        this.motions.clear()
    }

}

object GDEventForces {
    final class Motion {

        var vx : Double = scala.compiletime.uninitialized

        var vy : Double = scala.compiletime.uninitialized

        var xFraction : Double = scala.compiletime.uninitialized

        var yFraction : Double = scala.compiletime.uninitialized

        var angleFraction : Double = scala.compiletime.uninitialized

        var impulseFrame : Long = -1

        var frameX : Double = scala.compiletime.uninitialized

        var frameY : Double = scala.compiletime.uninitialized

    }

}


