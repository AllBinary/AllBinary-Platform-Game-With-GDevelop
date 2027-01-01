/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject

/** Per-emitter history in update frames, independent of render frequency. */
final class GDShadowClones(param_owner : GDGameLayer) {
    import _root_.org.allbinary.game.canvas.GDShadowClones.{*}

    private var owner : GDGameLayer = scala.compiletime.uninitialized

    private val clones : ArrayList[GDGameLayer] = new ArrayList()

    private val history : ArrayList[Pose] = new ArrayList()

    private var head : Int = scala.compiletime.uninitialized

    //Constructor
    {
        val owner : GDGameLayer = param_owner
        this.owner = owner
    }

    private def trim(count : Int) : Unit = {

        {
            while (this.clones.size() > count) {
                val clone : GDGameLayer = this.clones.remove(this.clones.size() - 1)
                this.owner.linkedGDGameLayerList.remove(clone)
                clone.linkedGDGameLayerList.remove(this.owner)
                if (!clone.isDestroyed()) {
                    clone.setDestroyed(true)
                }
            }
        }
    }

    def expired() : Boolean = {
        if (!this.owner.isDestroyed()) {
            return false
        }
        this.trim(0)
        return true
    }

    def animate(state : GDInstructionState, factory : GDExtensionObjectList, count : Int, gap : Int, start : Double, end : Double, targetScale : Double, scaleX : Boolean, scaleY : Boolean, angle : Boolean, animation : Boolean, frame : Boolean, horizontal : Boolean, vertical : Boolean) : Unit = {
        if (((count < 0) || (gap < 0)) || ((count.toLong * Math.max(gap, 1)) >= Integer.MAX_VALUE)) {
            throw new IllegalArgumentException("Invalid shadow history size")
        }
        val source : GDObject = this.owner.gdObject
        val size : Int = (count * gap) + 1
        if (this.history.size() != size) {
            this.history.clear()
            this.head = 0

            {
                var i : Int = 0
                while (i < size) {
                    val initial : Pose = new Pose()
                    initial.read(this.owner)
                    this.history.add(initial)
                    i += 1
                }
            }
        }
        this.history.get(this.head).read(this.owner)
        this.trim(count)
        val lastOpacity : Double = Math.max(end, (start - end) / (count + 1))
        val lastScale : Double = Math.max(targetScale, 1.0 / (count + 1))

        {
            var i : Int = 0
            while (i < count) {
                val pose : Pose = this.history.get(((this.head + size) - ((i + 1) * gap)) % size)
                if ((this.clones.size() == i) || this.clones.get(i).isDestroyed()) {
                    val next : GDGameLayer = factory.create(state, pose.x, pose.y, source.gdLayerName)
                    if (this.clones.size() == i) {
                        this.clones.add(next)
                    } else {
                        this.owner.linkedGDGameLayerList.remove(this.clones.set(i, next))
                    }
                    this.owner.linkedGDGameLayerList.add(next)
                    next.linkedGDGameLayerList.add(this.owner)
                    next.gdObject.zOrder = source.zOrder - 1
                    next.moveDXYZ(0, 0, next.gdObject.zOrder - next.getZP())
                    state.updateDepth(next)
                }
                val clone : GDGameLayer = this.clones.get(i)
                val anyType : GDObject = clone.gdObject
                val ratio : Double = (i + 1.0) / count
                clone.setPosition(pose.x, pose.y, anyType.zOrder)
                anyType.opacity = (source.opacity * ((start * (1 - ratio)) + (lastOpacity * ratio))).toFloat
                anyType.scaleX = GDShadowClones.scale(pose.scaleX, lastScale, ratio, scaleX, horizontal)
                anyType.scaleY = GDShadowClones.scale(pose.scaleY, lastScale, ratio, scaleY, vertical)
                if (angle) {
                    anyType.setAngle(pose.angle, clone)
                }
                if (animation && anyType.setAnimationByIndex(pose.animation)) {
                    clone.resetAnimation()
                }
                if (frame) {
                    clone.pauseAnimation()
                    clone.changeFrame(pose.frame)
                }
                clone.updateGDObject(0)
                i += 1
            }
        }
        this.head = (this.head + 1) % size
    }

}

object GDShadowClones {
    final class Pose {

        private[GDShadowClones] var x : Int = scala.compiletime.uninitialized

        private[GDShadowClones] var y : Int = scala.compiletime.uninitialized

        private[GDShadowClones] var angle : Short = scala.compiletime.uninitialized

        private[GDShadowClones] var scaleX : Float = scala.compiletime.uninitialized

        private[GDShadowClones] var scaleY : Float = scala.compiletime.uninitialized

        private[GDShadowClones] var animation : Int = scala.compiletime.uninitialized

        private[GDShadowClones] var frame : Int = scala.compiletime.uninitialized

        def read(owner : GDGameLayer) : Unit = {
            val anyType : GDObject = owner.gdObject
            this.x = anyType.X()
            this.y = anyType.Y()
            this.angle = anyType.Angle().toShort
            this.scaleX = anyType.scaleX
            this.scaleY = anyType.scaleY
            this.animation = anyType.animation
            this.frame = owner.getIndexedAnimationInterface().getFrame()
        }

    }

    private def scale(value : Float, end : Double, ratio : Double, copyScale : Boolean, copyFlip : Boolean) : Float = {
        val magnitude : Double = (if (end != 1) (Math.abs(value) * (1 - ratio)) + (end * ratio) else ((if (copyScale) Math.abs(value) else 1)).toDouble)
        return ((if (copyFlip && (value < 0)) -magnitude else magnitude)).toFloat
    }

}


