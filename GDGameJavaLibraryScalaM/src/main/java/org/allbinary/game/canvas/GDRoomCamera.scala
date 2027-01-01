/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject

/** State for the RoomBasedCameraMovement extension in one scene. */
final class GDRoomCamera {
    import _root_.org.allbinary.game.canvas.GDRoomCamera.{*}

    private val active : ArrayList[GDGameLayer] = new ArrayList()

    private var centerX : Double = scala.compiletime.uninitialized

    private var centerY : Double = scala.compiletime.uninitialized

    var changed : Boolean = scala.compiletime.uninitialized

    var moving : Boolean = scala.compiletime.uninitialized

    var zooming : Boolean = scala.compiletime.uninitialized

    def reset() : Unit = {
        this.active.clear()
        this.changed = false
        this.moving = false
        this.zooming = false
    }

    def follow(state : GDInstructionState, rooms : ArrayList[GDGameLayer], trigger : GDObject, camera : String, speed : Double, maxZoom : Double, minZoom : Double, margin : Double, width : Int, height : Int) : Unit = {
        this.changed = false
        this.moving = false
        this.zooming = false
        val x : Int = trigger.CenterX()
        val y : Int = trigger.CenterY()

        {
            val iterator_N86006 = rooms.iterator()
            while (iterator_N86006.hasNext()) {
                val layer : GDGameLayer = iterator_N86006.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N86006 : scala.util.boundary.Label[Unit]) ?=>
                    val room : GDObject = layer.gdObject
                    if ((((layer.isDestroyed() || (x < room.X())) || (x >= (room.X() + room.width))) || (y < room.Y())) || (y >= (room.Y() + room.height))) {
                        scala.util.boundary.break()(using continue_N86006)
                    }
                    if (this.active.isEmpty()) {
                        this.centerX = state.cameraLeft(camera) + (width * 0.5)
                        this.centerY = state.cameraTop(camera) + (height * 0.5)
                    } else if (this.active.get(0) ne layer) {
                        this.changed = true
                    }
                    this.active.clear()
                    this.active.add(layer)
                    val goalX : Double = GDRoomCamera.target(x, room.X(), room.width, width, margin)
                    val goalY : Double = GDRoomCamera.target(y, room.Y(), room.height, height, margin)
                    val fit : Double = Math.min(width / (room.width + (2 * margin)), height / (room.height + (2 * margin)))
                    val goalZoom : Double = Math.max(minZoom, Math.min((if (maxZoom > 0) maxZoom else 1), fit))
                    val ratio : Double = (if (speed > 0) speed else 0.1)
                    val zoom : Double = state.cameraZoom(camera)
                    val nextZoom : Double = Math.ceil((zoom + ((goalZoom - zoom) * ratio)) * 1000) / 1000
                    val nextX : Double = Math.ceil((this.centerX + ((goalX - this.centerX) * ratio)) * 100) / 100
                    val nextY : Double = Math.ceil((this.centerY + ((goalY - this.centerY) * ratio)) * 100) / 100
                    this.moving = (nextX != this.centerX) || (nextY != this.centerY)
                    this.zooming = nextZoom != zoom
                    this.centerX = nextX
                    this.centerY = nextY
                    state.easeView(camera, nextX - (width * 0.5), nextY - (height * 0.5), nextZoom, 1)
                    return
                }
            }
        }
    }

}

object GDRoomCamera {
    private def target(position : Double, start : Int, size : Int, view : Int, margin : Double) : Double = {
        if ((size + (2 * margin)) <= view) {
            return start + (size * 0.5)
        }
        return Math.max((start - margin) + (view * 0.5), Math.min(position, ((start + size) + margin) - (view * 0.5)))
    }

}


