
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject

open class GDRoomCamera : java.lang.Object {
    companion object {
        private fun target(position: Double, start: Int, size: Int, view: Int, margin: Double): Double {
            if (size.toDouble() + 2.0 * margin <= view.toDouble()) {
                return start.toDouble() + size.toDouble() * 0.5
            }
            return Math.max(start.toDouble() - margin + view.toDouble() * 0.5, Math.min(position, (start + size).toDouble() + margin - view.toDouble() * 0.5))
        }

    }

    constructor() : super()

    private val active: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()

    private var centerX: Double = 0.0

    private var centerY: Double = 0.0

    @JvmField var changed: Boolean = false

    @JvmField var moving: Boolean = false

    @JvmField var zooming: Boolean = false

    open fun reset() {
        this.active.clear()
        this.changed = false
        this.moving = false
        this.zooming = false
    }

    open fun follow(state: GDInstructionState?, rooms: ArrayList<GDGameLayer?>?, trigger: GDObject?, camera: String?, speed: Double, maxZoom: Double, minZoom: Double, margin: Double, width: Int, height: Int) {
        this.changed = false
        this.moving = false
        this.zooming = false
        val x: Int = trigger!!.CenterX()
        val y: Int = trigger!!.CenterY()
        for (layer in rooms!!) {
            val room: GDObject = layer!!.gdObject
            if (layer!!.isDestroyed() || x < room.X() || x >= room.X() + room.width || y < room.Y() || y >= room.Y() + room.height) {
                continue
            }
            if (this.active.isEmpty()) {
                this.centerX = state!!.cameraLeft(camera).toDouble() + width.toDouble() * 0.5
                this.centerY = state!!.cameraTop(camera).toDouble() + height.toDouble() * 0.5
            } else if (this.active.get(0) !== layer) {
                this.changed = true
            }
            this.active.clear()
            this.active.add(layer)
            val goalX: Double = GDRoomCamera.target(x.toDouble(), room.X(), room.width, width, margin)
            val goalY: Double = GDRoomCamera.target(y.toDouble(), room.Y(), room.height, height, margin)
            val fit: Double = Math.min(width.toDouble() / (room.width.toDouble() + 2.0 * margin), height.toDouble() / (room.height.toDouble() + 2.0 * margin))
            val goalZoom: Double = Math.max(minZoom, Math.min(if (maxZoom > 0.0) maxZoom else 1.0, fit))
            val ratio: Double = if (speed > 0.0) speed else 0.1
            val zoom: Double = state!!.cameraZoom(camera)
            val nextZoom: Double = Math.ceil((zoom + (goalZoom - zoom) * ratio) * 1000.0) / 1000.0
            val nextX: Double = Math.ceil((this.centerX + (goalX - this.centerX) * ratio) * 100.0) / 100.0
            val nextY: Double = Math.ceil((this.centerY + (goalY - this.centerY) * ratio) * 100.0) / 100.0
            this.moving = nextX != this.centerX || nextY != this.centerY
            this.zooming = nextZoom != zoom
            this.centerX = nextX
            this.centerY = nextY
            state!!.easeView(camera, nextX - width.toDouble() * 0.5, nextY - height.toDouble() * 0.5, nextZoom, 1.0)
            return
        }
    }

}


