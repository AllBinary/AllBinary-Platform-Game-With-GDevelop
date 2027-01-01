/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.IdentityHashMap
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject

/** Fixed-step ground and air motion on a Tiled polygon profile. */
final class GDHedgehogMotion {
    import _root_.org.allbinary.game.canvas.GDHedgehogMotion.{*}

    private val bodies : IdentityHashMap[GDGameLayer, Body] = new IdentityHashMap()

    private def body(layer : GDGameLayer) : Body = {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, new Body(layer))
        }
        return this.bodies.get(layer)
    }

    def reset() : Unit = {
        this.bodies.clear()
    }

    def control(layer : GDGameLayer, control : String) : Unit = {
        val body : Body = this.body(layer)
        if ("Left".equals(control)) {
            body.left = true
        } else if ("Right".equals(control)) {
            body.right = true
        } else if ("Jump".equals(control)) {
            body.jump = true
        }
    }

    def step(layer : GDGameLayer, state : GDInstructionState, profile : Profile, milliseconds : Long, name : String, controls : Boolean, gravity : Double, jump : Double, maxSpeed : Double, fallLimit : Double, acceleration : Double, airAcceleration : Double, friction : Double, braking : Double, jumpReducer : Double, originToFoot : Double, sensor : Double) : Unit = {
        val body : Body = this.body(layer)
        val anyType : GDObject = layer.gdObject
        val foot : Double = anyType.height
        if (controls) {
            body.left |= state.held("Left")
            body.right |= state.held("Right")
            body.jump |= state.held("Space")
        }
        if ((Math.round(body.x) != layer.getXP()) || (Math.round(body.y) != layer.getYP())) {
            body.x = layer.getXP()
            body.y = layer.getYP()
            body.grounded = false
        }
        if (!body.placed) {
            // GDevelop places the sprite by its origin. The layer draws from the upper left.
            body.y -= foot - originToFoot
            body.placed = true
        }
        val direction : Int = ((if (body.right) 1 else 0)) - ((if (body.left) 1 else 0))
        if ((!body.jump && body.previousJump) && (body.vy < (-jump * jumpReducer))) {
            body.vy = -jump * jumpReducer
        }
        val steps : Int = Math.max(1, Math.ceil(Math.min(100, milliseconds) / 8.0).toInt)
        val dt : Double = (Math.min(100, milliseconds) * 0.001) / steps

        {
            var i : Int = 0
            while (i < steps) {
                val bottom : Double = body.y + foot
                val rate : Double = (if (body.grounded) ((if (direction == 0) friction else ((if ((body.vx * direction) < 0) braking else acceleration)))) else airAcceleration)
                if ((direction != 0) || body.grounded) {
                    body.vx = GDHedgehogMotion.approach(body.vx, direction * maxSpeed, rate * dt)
                }
                if ((body.grounded && body.jump) && !body.previousJump) {
                    body.vy = -jump
                    body.grounded = false
                }
                val dx : Double = body.vx * dt
                body.x += dx
                body.vy = Math.min(fallLimit, body.vy + (gravity * dt))
                val dy : Double = body.vy * dt
                val snap : Double = (if (body.grounded) Math.max(3, Math.abs(dx) + 1) else 1)
                val surface : Double = profile.support(body.x + sensor, bottom, snap, Math.max(snap, dy))
                if ((body.vy >= 0) && _root_.java.lang.Double.isFinite(surface)) {
                    body.y = surface - foot
                    body.vy = 0
                    body.grounded = true
                } else {
                    body.grounded = false
                    body.y += dy
                }
                i += 1
            }
        }
        anyType.setX(Math.round(body.x).toInt)
        anyType.setY(Math.round(body.y).toInt)
        layer.updatePosition()
        val prefix : String = ("__behavior." + name) + "."
        state.variables.set(anyType, prefix + "GroundSpeed", _root_.java.lang.Double.valueOf(body.vx))
        state.variables.set(anyType, prefix + "SpeedX", _root_.java.lang.Double.valueOf(body.vx))
        state.variables.set(anyType, prefix + "SpeedY", _root_.java.lang.Double.valueOf(body.vy))
        state.variables.set(anyType, prefix + "IsOnFloor", _root_.java.lang.Boolean.valueOf(body.grounded))
        state.variables.set(anyType, prefix + "IsJumping", _root_.java.lang.Boolean.valueOf(!body.grounded && (body.vy < 0)))
        state.variables.set(anyType, prefix + "IsLeftKeyPressed", _root_.java.lang.Boolean.valueOf(body.left))
        state.variables.set(anyType, prefix + "IsRightKeyPressed", _root_.java.lang.Boolean.valueOf(body.right))
        body.previousJump = body.jump
        body.left = false
        body.right = false
        body.jump = false
    }

}

object GDHedgehogMotion {
    final class Body(param_layer : GDGameLayer) {

        var x : Double = scala.compiletime.uninitialized

        var y : Double = scala.compiletime.uninitialized

        var vx : Double = scala.compiletime.uninitialized

        var vy : Double = scala.compiletime.uninitialized

        var grounded : Boolean = scala.compiletime.uninitialized

        var placed : Boolean = scala.compiletime.uninitialized

        var left : Boolean = scala.compiletime.uninitialized

        var right : Boolean = scala.compiletime.uninitialized

        var jump : Boolean = scala.compiletime.uninitialized

        var previousJump : Boolean = scala.compiletime.uninitialized

        //Constructor
        {
            val layer : GDGameLayer = param_layer
            this.x = layer.getXP()
            this.y = layer.getYP()
        }

    }

    final class Profile(param_encoded : String) {

        private[GDHedgehogMotion] val edges : ArrayList[Array[Int]] = new ArrayList()

        //Constructor
        {
            val encoded : String = param_encoded
            var index : Int = 0

            {
                while (index < encoded.length()) {
                    val edge : Array[Int] = new Array[Int](4)

                    {
                        var i : Int = 0
                        while (i < edge.length) {
                            val end : Int = encoded.indexOf(',', index)
                            edge(i) = Integer.parseInt(encoded.substring(index, end))
                            index = end + 1
                            i += 1
                        }
                    }
                    this.edges.add(edge)
                }
            }
        }

        private[GDHedgehogMotion] def support(x : Double, bottom : Double, above : Double, below : Double) : Double = {
            var nearest : Double = _root_.java.lang.Double.POSITIVE_INFINITY

            {
                var i : Int = 0
                while (i < this.edges.size()) {
                    scala.util.boundary { (continue_N87120 : scala.util.boundary.Label[Unit]) ?=>
                        val edge : Array[Int] = this.edges.get(i)
                        if ((x < edge(0)) || (x >= edge(2))) {
                            scala.util.boundary.break()(using continue_N87120)
                        }
                        val y : Double = edge(1) + (((x - edge(0)) * (edge(3) - edge(1))) / (edge(2) - edge(0)))
                        if (((bottom - above) <= y) && (y <= (bottom + below))) {
                            nearest = Math.min(nearest, y)
                        }
                    }
                    i += 1
                }
            }
            return nearest
        }

    }

    private def approach(value : Double, target : Double, change : Double) : Double = {
        return (if (value < target) Math.min(target, value + change) else Math.max(target, value - change))
    }

}


