
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer

open class GDObjectSpawner : java.lang.Object {
    constructor() : super()

    private val children: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()

    private var maximum: Int = 0

    private var offsetX: Int = 0

    private var offsetY: Int = 0

    private var last: Long = 0L

    private var full: Boolean = false

    private var unlimited: Boolean = false

    @JvmField var capacity: Int = 0

    @JvmField var period: Double = 0.0

    @JvmField var spawned: Boolean = false

    open fun configure(period: Double, capacity: Int, maximum: Int, offsetX: Int, offsetY: Int, unlimited: Boolean) {
        this.period = period
        this.capacity = capacity
        this.maximum = maximum
        this.offsetX = offsetX
        this.offsetY = offsetY
        this.unlimited = unlimited
    }

    open fun capacity(): Int {
        return this.capacity
    }

    open fun period(): Double {
        return this.period
    }

    open fun active(): Int {
        return this.children.size
    }

    open fun spawn(state: GDInstructionState?, owner: GDGameLayer?, target: GDExtensionObjectList?) {
        this.spawned = false
        val now: Long = state!!.sceneTime()
        var i: Int = this.children.size - 1
        while (i >= 0) {
            val child: GDGameLayer? = this.children.get(i)
            if (child!!.isDestroyed() || !target!!.instances!!.contains(child!!)) {
                this.children.removeAt(i)
            }
            i--
        }
        if (this.maximum > 0 && this.children.size >= this.maximum) {
            this.full = true
            return
        }
        if (this.full || now < this.last) {
            this.last = now
            this.full = false
        }
        if (!this.unlimited && this.capacity <= 0 || (now - this.last).toDouble() <= 1000.0 * this.period) {
            return
        }
        val child_1: GDGameLayer? = target!!.create(state, owner!!.gdObject.BoundingBoxCenterX() + this.offsetX, owner!!.gdObject.BoundingBoxCenterY() + this.offsetY, owner!!.gdObject.gdLayerName)
        child_1!!.linkedGDGameLayerList.add(owner!!)
        owner!!.linkedGDGameLayerList.add(child_1!!)
        this.children.add(child_1)
        if (!this.unlimited) {
            this.capacity--
        }
        this.last = now
        this.spawned = true
    }

}


