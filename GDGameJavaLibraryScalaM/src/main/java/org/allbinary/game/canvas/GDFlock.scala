/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.IdentityHashMap
import _root_.java.util.WeakHashMap
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject
import _root_.org.allbinary.util.BasicArrayList

/** Integrates one flock per object collection. All steering uses the same pre-step positions. */
final class GDFlock {
    import _root_.org.allbinary.game.canvas.GDFlock.{*}

    private val flock : WeakHashMap[GDGameLayer, Bird] = new WeakHashMap()

    private val stepped : IdentityHashMap[BasicArrayList, _root_.java.lang.Long] = new IdentityHashMap()

    private var birds : Array[Bird] = new Array[Bird](0)

    private def bird(layer : GDGameLayer) : Bird = {
        if (!this.flock.containsKey(layer)) {
            val bird : Bird = new Bird()
            bird.x = layer.getXP()
            bird.y = layer.getYP()
            this.flock.put(layer, bird)
        }
        return this.flock.get(layer)
    }

    def set(layer : GDGameLayer, key : String, value : Double) : Unit = {
        val bird : Bird = this.bird(layer)
        bird.changed |= GDFlock.settingMask(key)
        GDFlock.apply(bird, key, value)
    }

    def needsConfiguration(layer : GDGameLayer) : Boolean = {
        return !this.bird(layer).configured
    }

    def initial(layer : GDGameLayer, key : String, value : Double) : Unit = {
        val bird : Bird = this.bird(layer)
        if ((bird.changed & GDFlock.settingMask(key)) == 0) {
            GDFlock.apply(bird, key, value)
        }
    }

    def seek(layer : GDGameLayer, target : GDGameLayer, weight : Double) : Unit = {
        this.seek(layer, target.gdObject.CenterX(), target.gdObject.CenterY(), weight)
    }

    def seek(layer : GDGameLayer, x : Double, y : Double, weight : Double) : Unit = {
        this.bird(layer).point(x - layer.gdObject.CenterX(), y - layer.gdObject.CenterY(), weight)
    }

    def avoid(layer : GDGameLayer, x : Double, y : Double, radius : Double, weight : Double) : Unit = {
        val bird : Bird = this.bird(layer)
        val speed : Double = Math.hypot(bird.vx, bird.vy)
        if ((speed == 0) || (radius <= 0)) {
            return
        }
        val dx : Double = x - layer.gdObject.CenterX()
        val dy : Double = y - layer.gdObject.CenterY()
        val distance : Double = ((bird.vy * dx) - (bird.vx * dy)) / speed
        if ((distance > 0) && (distance < radius)) {
            bird.point(-dy, dx, weight)
        } else if ((distance < 0) && (distance > -radius)) {
            bird.point(dy, -dx, weight)
        }
    }

    def step(layers : BasicArrayList, frame : Long, elapsed : Long, rotate : Boolean) : Unit = {
        if (this.stepped.containsKey(layers) && (this.stepped.get(layers) == frame)) {
            return
        }
        this.stepped.put(layers, frame)
        val size : Int = layers.size()
        if (this.birds.length < size) {
            this.birds = new Array[Bird](size)
        }

        {
            var i : Int = 0
            while (i < size) {
                val layer : GDGameLayer = layers.get(i).asInstanceOf[GDGameLayer]
                val bird : Bird = this.bird(layer)
                if (layer.getXP() != Math.round(bird.x)) {
                    bird.x = layer.getXP()
                }
                if (layer.getYP() != Math.round(bird.y)) {
                    bird.y = layer.getYP()
                }
                bird.rotate = rotate
                bird.configured = true
                this.birds(i) = bird
                i += 1
            }
        }

        {
            var i : Int = 0
            while (i < size) {
                this.birds(i).steer(this.birds, size)
                i += 1
            }
        }
        val seconds : Double = Math.max(0, elapsed) * 0.001

        {
            var i : Int = 0
            while (i < size) {
                this.birds(i).move(layers.get(i).asInstanceOf[GDGameLayer], seconds)
                i += 1
            }
        }
    }

    def remove(layer : GDGameLayer) : Unit = {
        this.flock.remove(layer)
    }

    def clear() : Unit = {
        this.flock.clear()
        this.stepped.clear()
        this.birds = new Array[Bird](0)
    }

}

object GDFlock {
    final class Bird {

        var x : Double = scala.compiletime.uninitialized

        var y : Double = scala.compiletime.uninitialized

        var vx : Double = scala.compiletime.uninitialized

        var vy : Double = scala.compiletime.uninitialized

        var ax : Double = scala.compiletime.uninitialized

        var ay : Double = scala.compiletime.uninitialized

        var requestX : Double = scala.compiletime.uninitialized

        var requestY : Double = scala.compiletime.uninitialized

        var speed : Double = 360

        var acceleration : Double = 360

        var cohesion : Double = 1

        var separation : Double = 10

        var alignment : Double = 1

        var cohesionRadius : Double = 64

        var separationRadius : Double = 32

        var alignmentRadius : Double = 48

        var rotate : Boolean = true

        var configured : Boolean = scala.compiletime.uninitialized

        var changed : Int = scala.compiletime.uninitialized

        def point(dx : Double, dy : Double, weight : Double) : Unit = {
            val length : Double = Math.hypot(dx, dy)
            if (length > 0) {
                this.requestX += (weight * dx) / length
                this.requestY += (weight * dy) / length
            }
        }

        def steer(neighbors : Array[Bird], size : Int) : Unit = {
            var separateX : Double = 0
            var separateY : Double = 0
            var alignX : Double = 0
            var alignY : Double = 0
            var gatherX : Double = 0
            var gatherY : Double = 0
            val close : Double = this.separationRadius * this.separationRadius
            val parallel : Double = this.alignmentRadius * this.alignmentRadius
            val gather : Double = this.cohesionRadius * this.cohesionRadius

            {
                var i : Int = 0
                while (i < size) {
                    scala.util.boundary { (continue_N80977 : scala.util.boundary.Label[Unit]) ?=>
                        val other : Bird = neighbors(i)
                        if (other eq this) {
                            scala.util.boundary.break()(using continue_N80977)
                        }
                        val dx : Double = other.x - this.x
                        val dy : Double = other.y - this.y
                        val distance : Double = (dx * dx) + (dy * dy)
                        if ((distance < close) && (distance > 0)) {
                            separateX -= dx / distance
                            separateY -= dy / distance
                        }
                        if (distance < parallel) {
                            alignX += other.vx
                            alignY += other.vy
                        }
                        if (distance < gather) {
                            gatherX += dx
                            gatherY += dy
                        }
                    }
                    i += 1
                }
            }
            this.point(separateX, separateY, this.separation)
            this.point(alignX, alignY, this.alignment)
            this.point(gatherX, gatherY, this.cohesion)
            val desired : Double = Math.hypot(this.requestX, this.requestY)
            val factor : Double = (if (desired > 0) this.speed / desired else 0)
            this.ax = (this.requestX * factor) - this.vx
            this.ay = (this.requestY * factor) - this.vy
            val length : Double = Math.hypot(this.ax, this.ay)
            if (length > this.acceleration) {
                this.ax *= this.acceleration / length
                this.ay *= this.acceleration / length
            }
            this.requestX = 0
            this.requestY = 0
        }

        def move(layer : GDGameLayer, seconds : Double) : Unit = {
            val oldX : Double = this.vx
            val oldY : Double = this.vy
            this.vx += this.ax * seconds
            this.vy += this.ay * seconds
            val length : Double = Math.hypot(this.vx, this.vy)
            if (length > this.speed) {
                this.vx *= this.speed / length
                this.vy *= this.speed / length
            }
            this.x += ((oldX + this.vx) * seconds) * 0.5
            this.y += ((oldY + this.vy) * seconds) * 0.5
            val anyType : GDObject = layer.gdObject
            anyType.setX(Math.round(this.x).toInt)
            anyType.setY(Math.round(this.y).toInt)
            if (this.rotate && (length > 0)) {
                val heading : Short = Math.floorMod(Math.round(Math.toDegrees(Math.atan2(this.vy, this.vx))).toInt, 360).toShort
                if (layer.worldImage.length > 0) {
                    // The world renderer rotates the source on draw. Avoid rotating the unused animation too.
                    anyType.setAngle(heading)
                } else {
                    anyType.setAngle(heading, layer)
                }
            }
            layer.updatePosition()
        }

    }

    private def settingMask(key : String) : Int = {
        key match {
            case "MaxSpeed" => {
                return 1
            }
            case "MaxAcceleration" => {
                return 2
            }
            case "AlignmentWeight" => {
                return 4
            }
            case "SeparationWeight" => {
                return 8
            }
            case "CohesionWeight" => {
                return 16
            }
            case "AlignmentRadius" => {
                return 32
            }
            case "SeparationRadius" => {
                return 64
            }
            case "CohesionRadius" => {
                return 128
            }
            case _ => {
                return 0
            }
        }
        throw new IllegalStateException()
    }

    private def apply(bird : Bird, key : String, value : Double) : Unit = {
        key match {
            case "MaxSpeed" => {
                bird.speed = Math.max(0, value)

            }
            case "MaxAcceleration" => {
                bird.acceleration = Math.max(0, value)

            }
            case "AlignmentWeight" => {
                bird.alignment = value

            }
            case "SeparationWeight" => {
                bird.separation = value

            }
            case "CohesionWeight" => {
                bird.cohesion = value

            }
            case "AlignmentRadius" => {
                bird.alignmentRadius = Math.max(0, value)

            }
            case "SeparationRadius" => {
                bird.separationRadius = Math.max(0, value)

            }
            case "CohesionRadius" => {
                bird.cohesionRadius = Math.max(0, value)

            }
            case _ => {
            }
        }
    }

}


