
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import java.util.ArrayList
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layout.GDObject
import java.util.IdentityHashMap
import java.util.Random

open class GDInstanceSelection : java.lang.Object {
    constructor() : super()

    private val members: IdentityHashMap<GDGameLayer?, Boolean?> = IdentityHashMap<GDGameLayer?, Boolean?>()

    open fun reset() {
        this.members.clear()
    }

    open fun include(layer: GDGameLayer?) {
        this.members.put(layer, java.lang.Boolean.TRUE)
    }

    open fun includes(layer: GDGameLayer?): Boolean {
        return java.lang.Boolean.TRUE!!.equals(this.members.get(layer))
    }

    open fun consider(layer: GDGameLayer?) {
        if (!this.members.containsKey(layer)) {
            this.members.put(layer, java.lang.Boolean.FALSE)
        }
    }

    open fun restrict(layers: ArrayList<GDGameLayer?>?) {
        var i: Int = layers!!.size - 1
        while (i >= 0) {
            val layer: GDGameLayer? = layers!!.get(i)
            if (java.lang.Boolean.FALSE!!.equals(this.members.get(layer))) {
                layers!!.removeAt(i)
            }
            i--
        }
    }

    open fun choose(layers: ArrayList<GDGameLayer?>?, random: Random?): Boolean {
        var live: Int = 0
        for (layer in layers!!) {
            this.consider(layer)
            if (!layer!!.isDestroyed()) {
                live++
            }
        }
        if (live == 0) {
            return false
        }
        var index: Int = random!!.nextInt(live)
        for (layer_1 in layers!!) {
            if (!layer_1!!.isDestroyed() && index-- == 0) {
                this.include(layer_1)
                return true
            }
        }
        return false
    }

    open fun facing(subjects: ArrayList<GDGameLayer?>?, targets: ArrayList<GDGameLayer?>?, tolerance: Double, inverted: Boolean): Boolean {
        var matched: Boolean = false
        if (!inverted) {
            for (layer in targets!!) {
                this.consider(layer)
            }
        }
        for (first in subjects!!) {
            this.consider(first)
            if (first!!.isDestroyed()) {
                continue
            }
            val subject: GDObject = first!!.gdObject
            val x: Double = subject.X().toDouble() + subject.width.toDouble() * 0.5
            val y: Double = subject.Y().toDouble() + subject.height.toDouble() * 0.5
            var any: Boolean = false
            for (second in targets!!) {
                if (first === second || second!!.isDestroyed()) {
                    continue
                }
                val target: GDObject = second!!.gdObject
                val dx: Double = target.X().toDouble() + target.width.toDouble() * 0.5 - x
                val dy: Double = target.Y().toDouble() + target.height.toDouble() * 0.5 - y
                val angle: Double = Math.toDegrees(Math.atan2(dy, dx))
                val delta: Double = Math.IEEEremainder(subject.Angle().toDouble() - angle, 360.0)
                if (Math.abs(delta) <= tolerance * 0.5) {
                    any = true
                    if (!inverted) {
                        this.include(second)
                    }
                }
            }
            if (any != inverted) {
                this.include(first)
                matched = true
            }
        }
        return matched
    }

}


