/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.org.allbinary.game.layer.GDGameLayer

/** Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. */
final class GDObjectSpawner {

    private val children : ArrayList[GDGameLayer] = new ArrayList()

    private var maximum : Int = scala.compiletime.uninitialized

    private var offsetX : Int = scala.compiletime.uninitialized

    private var offsetY : Int = scala.compiletime.uninitialized

    private var last : Long = scala.compiletime.uninitialized

    private var full : Boolean = scala.compiletime.uninitialized

    private var unlimited : Boolean = scala.compiletime.uninitialized

    var capacity_GDObjectSpawner : Int = scala.compiletime.uninitialized

    var period_GDObjectSpawner : Double = scala.compiletime.uninitialized

    var spawned : Boolean = scala.compiletime.uninitialized

    def configure(period : Double, capacity : Int, maximum : Int, offsetX : Int, offsetY : Int, unlimited : Boolean) : Unit = {
        this.period_GDObjectSpawner = period
        this.capacity_GDObjectSpawner = capacity
        this.maximum = maximum
        this.offsetX = offsetX
        this.offsetY = offsetY
        this.unlimited = unlimited
    }

    def capacity() : Int = {
        return this.capacity_GDObjectSpawner
    }

    def period() : Double = {
        return this.period_GDObjectSpawner
    }

    def active() : Int = {
        return this.children.size()
    }

    def spawn(state : GDInstructionState, owner : GDGameLayer, target : GDExtensionObjectList) : Unit = {
        this.spawned = false
        val now : Long = state.sceneTime()

        {
            var i : Int = this.children.size() - 1
            while (i >= 0) {
                val child : GDGameLayer = this.children.get(i)
                if (child.isDestroyed() || !target.instances.contains(child)) {
                    this.children.remove(i)
                }
                i -= 1
            }
        }
        if ((this.maximum > 0) && (this.children.size() >= this.maximum)) {
            this.full = true
            return
        }
        if (this.full || (now < this.last)) {
            this.last = now
            this.full = false
        }
        if ((!this.unlimited && (this.capacity_GDObjectSpawner <= 0)) || ((now - this.last) <= (1000 * this.period_GDObjectSpawner))) {
            return
        }
        val child : GDGameLayer = target.create(state, owner.gdObject.BoundingBoxCenterX() + this.offsetX, owner.gdObject.BoundingBoxCenterY() + this.offsetY, owner.gdObject.gdLayerName)
        child.linkedGDGameLayerList.add(owner)
        owner.linkedGDGameLayerList.add(child)
        this.children.add(child)
        if (!this.unlimited) {
            this.capacity_GDObjectSpawner -= 1
        }
        this.last = now
        this.spawned = true
    }

}

object GDObjectSpawner {
}


