
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject

open class GDShadowClones : java.lang.Object {
    companion object {
        private fun scale(value: Float, end: Double, ratio: Double, copyScale: Boolean, copyFlip: Boolean): Float {
            val magnitude: Double = if (end != 1.0) Math.abs(value).toDouble() * (1.0 - ratio) + end * ratio else (if (copyScale) Math.abs(value) else 1.0f).toDouble()
            return (if (copyFlip && value < 0.0f) -magnitude else magnitude).toFloat()
        }

    }

    open class Pose : java.lang.Object {
        constructor() : super()

        internal var x: Int = 0

        internal var y: Int = 0

        internal var angle: Short = 0

        internal var scaleX: Float = 0.0f

        internal var scaleY: Float = 0.0f

        internal var animation: Int = 0

        internal var frame: Int = 0

        open fun read(owner: GDGameLayer?) {
            val anyType: GDObject = owner!!.gdObject
            this.x = anyType.X()
            this.y = anyType.Y()
            this.angle = anyType.Angle()
            this.scaleX = anyType.scaleX
            this.scaleY = anyType.scaleY
            this.animation = anyType.animation
            this.frame = owner!!.getIndexedAnimationInterface().getFrame()
        }

    }

    private var owner: GDGameLayer? = null

    private val clones: ArrayList<GDGameLayer?> = ArrayList<GDGameLayer?>()

    private val history: ArrayList<GDShadowClones.Pose?> = ArrayList<GDShadowClones.Pose?>()

    private var head: Int = 0

    constructor(owner: GDGameLayer?) : super() {
        this.owner = owner
    }

    private fun trim(count: Int) {
        while (this.clones.size > count) {
            val clone: GDGameLayer? = this.clones.removeAt(this.clones.size - 1)
            this.owner!!.linkedGDGameLayerList.remove(clone!!)
            clone!!.linkedGDGameLayerList.remove(this.owner!!)
            if (!clone!!.isDestroyed()) {
                clone!!.setDestroyed(true)
            }
        }
    }

    open fun expired(): Boolean {
        if (!this.owner!!.isDestroyed()) {
            return false
        }
        this.trim(0)
        return true
    }

    open fun animate(state: GDInstructionState?, factory: GDExtensionObjectList?, count: Int, gap: Int, start: Double, end: Double, targetScale: Double, scaleX: Boolean, scaleY: Boolean, angle: Boolean, animation: Boolean, frame: Boolean, horizontal: Boolean, vertical: Boolean) {
        if (count < 0 || gap < 0 || count.toLong() * Math.max(gap, 1).toLong() >= java.lang.Integer.MAX_VALUE.toLong()) {
            throw IllegalArgumentException("Invalid shadow history size")
        }
        val source: GDObject = this.owner!!.gdObject
        val size: Int = count * gap + 1
        if (this.history.size != size) {
            this.history.clear()
            this.head = 0
            var i: Int = 0
            while (i < size) {
                val initial: GDShadowClones.Pose = GDShadowClones.Pose()
                initial.read(this.owner)
                this.history.add(initial)
                i++
            }
        }
        this.history.get(this.head)!!.read(this.owner)
        this.trim(count)
        val lastOpacity: Double = Math.max(end, (start - end) / (count + 1).toDouble())
        val lastScale: Double = Math.max(targetScale, 1.0 / (count + 1).toDouble())
        var i_1: Int = 0
        while (i_1 < count) {
            val pose: GDShadowClones.Pose? = this.history.get((this.head + size - (i_1 + 1) * gap) % size)
            if (this.clones.size == i_1 || this.clones.get(i_1)!!.isDestroyed()) {
                val next: GDGameLayer? = factory!!.create(state, pose!!.x, pose!!.y, source.gdLayerName)
                if (this.clones.size == i_1) {
                    this.clones.add(next)
                } else {
                    this.owner!!.linkedGDGameLayerList.remove(this.clones.set(i_1, next)!!)
                }
                this.owner!!.linkedGDGameLayerList.add(next!!)
                next!!.linkedGDGameLayerList.add(this.owner!!)
                next!!.gdObject.zOrder = source.zOrder - 1
                next!!.moveDXYZ(0, 0, next!!.gdObject.zOrder - next!!.getZP())
                state!!.updateDepth(next)
            }
            val clone: GDGameLayer? = this.clones.get(i_1)
            val anyType: GDObject = clone!!.gdObject
            val ratio: Double = (i_1.toDouble() + 1.0) / count.toDouble()
            clone!!.setPosition(pose!!.x, pose!!.y, anyType.zOrder)
            anyType.opacity = (source.opacity.toDouble() * (start * (1.0 - ratio) + lastOpacity * ratio)).toFloat()
            anyType.scaleX = GDShadowClones.scale(pose!!.scaleX, lastScale, ratio, scaleX, horizontal)
            anyType.scaleY = GDShadowClones.scale(pose!!.scaleY, lastScale, ratio, scaleY, vertical)
            if (angle) {
                anyType.setAngle(pose!!.angle, clone)
            }
            if (animation && anyType.setAnimationByIndex(pose!!.animation)) {
                clone!!.resetAnimation()
            }
            if (frame) {
                clone!!.pauseAnimation()
                clone!!.changeFrame(pose!!.frame)
            }
            clone!!.updateGDObject(0L)
            i_1++
        }
        this.head = (this.head + 1) % size
    }

}


