/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.ArrayList
import _root_.java.util.IdentityHashMap
import _root_.java.util.Random
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layout.GDObject

/** Picks are scoped by the generated condition/action IDs, including parent event picks. */
final class GDInstanceSelection {

    private val members : IdentityHashMap[GDGameLayer, _root_.java.lang.Boolean] = new IdentityHashMap()

    def reset() : Unit = {
        this.members.clear()
    }

    def include(layer : GDGameLayer) : Unit = {
        this.members.put(layer, _root_.java.lang.Boolean.TRUE)
    }

    def includes(layer : GDGameLayer) : Boolean = {
        return _root_.java.lang.Boolean.TRUE.equals(this.members.get(layer))
    }

    def consider(layer : GDGameLayer) : Unit = {
        if (!this.members.containsKey(layer)) {
            this.members.put(layer, _root_.java.lang.Boolean.FALSE)
        }
    }

    def restrict(layers : ArrayList[GDGameLayer]) : Unit = {

        {
            var i : Int = layers.size() - 1
            while (i >= 0) {
                val layer : GDGameLayer = layers.get(i)
                if (_root_.java.lang.Boolean.FALSE.equals(this.members.get(layer))) {
                    layers.remove(i)
                }
                i -= 1
            }
        }
    }

    def choose(layers : ArrayList[GDGameLayer], random : Random) : Boolean = {
        var live : Int = 0

        {
            val iterator_N81491 = layers.iterator()
            while (iterator_N81491.hasNext()) {
                val layer : GDGameLayer = iterator_N81491.next().asInstanceOf[GDGameLayer]
                this.consider(layer)
                if (!layer.isDestroyed()) {
                    live += 1
                }
            }
        }
        if (live == 0) {
            return false
        }
        var index : Int = random.nextInt(live)

        {
            val iterator_N81701 = layers.iterator()
            while (iterator_N81701.hasNext()) {
                val layer : GDGameLayer = iterator_N81701.next().asInstanceOf[GDGameLayer]
                if (!layer.isDestroyed() && ({ val value_N81741 = index; index -= 1; value_N81741 } == 0)) {
                    this.include(layer)
                    return true
                }
            }
        }
        return false
    }

    // EstTourne interprets the tolerance as the full angle of the cone.
    def facing(subjects : ArrayList[GDGameLayer], targets : ArrayList[GDGameLayer], tolerance : Double, inverted : Boolean) : Boolean = {
        var matched : Boolean = false
        if (!inverted) {

            {
                val iterator_N81991 = targets.iterator()
                while (iterator_N81991.hasNext()) {
                    val layer : GDGameLayer = iterator_N81991.next().asInstanceOf[GDGameLayer]
                    this.consider(layer)
                }
            }
        }

        {
            val iterator_N82069 = subjects.iterator()
            while (iterator_N82069.hasNext()) {
                val first : GDGameLayer = iterator_N82069.next().asInstanceOf[GDGameLayer]
                scala.util.boundary { (continue_N82069 : scala.util.boundary.Label[Unit]) ?=>
                    this.consider(first)
                    if (first.isDestroyed()) {
                        scala.util.boundary.break()(using continue_N82069)
                    }
                    val subject : GDObject = first.gdObject
                    val x : Double = subject.X() + (subject.width * 0.5)
                    val y : Double = subject.Y() + (subject.height * 0.5)
                    var any : Boolean = false

                    {
                        val iterator_N82362 = targets.iterator()
                        while (iterator_N82362.hasNext()) {
                            val second : GDGameLayer = iterator_N82362.next().asInstanceOf[GDGameLayer]
                            scala.util.boundary { (continue_N82362 : scala.util.boundary.Label[Unit]) ?=>
                                if ((first eq second) || second.isDestroyed()) {
                                    scala.util.boundary.break()(using continue_N82362)
                                }
                                val target : GDObject = second.gdObject
                                val dx : Double = (target.X() + (target.width * 0.5)) - x
                                val dy : Double = (target.Y() + (target.height * 0.5)) - y
                                val angle : Double = Math.toDegrees(Math.atan2(dy, dx))
                                val delta : Double = Math.IEEEremainder(subject.Angle() - angle, 360.0)
                                if (Math.abs(delta) <= (tolerance * 0.5)) {
                                    any = true
                                    if (!inverted) {
                                        this.include(second)
                                    }
                                }
                            }
                        }
                    }
                    if (any != inverted) {
                        this.include(first)
                        matched = true
                    }
                }
            }
        }
        return matched
    }

}

object GDInstanceSelection {
}


