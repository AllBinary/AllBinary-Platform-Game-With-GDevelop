/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.graphics.color.BasicColor

/** One running flash per behavior and object, advanced in layer time. */
final class GDFlash(param_kind : String, param_period : Double) {

    private var kind : String = scala.compiletime.uninitialized

    private var halfPeriod : Double = scala.compiletime.uninitialized

    private var elapsed : Long = scala.compiletime.uninitialized

    private var duration : Long = scala.compiletime.uninitialized

    private var running_GDFlash : Boolean = scala.compiletime.uninitialized

    private var original : Boolean = scala.compiletime.uninitialized

    private var opacity : Float = scala.compiletime.uninitialized

    private var target : Double = scala.compiletime.uninitialized

    private var color : BasicColor = scala.compiletime.uninitialized

    private var tint : BasicColor = scala.compiletime.uninitialized

    private var effect : String = ""

    //Constructor
    {
        val kind : String = param_kind
        val period : Double = param_period
        this.kind = kind
        this.halfPeriod = period
    }

    def running() : Boolean = {
        return this.running_GDFlash
    }

    def period() : Double = {
        return this.halfPeriod
    }

    def period(seconds : Double) : Unit = {
        this.halfPeriod = Math.max(0.001, seconds)
    }

    def start(layer : GDGameLayer, state : GDInstructionState, seconds : Double, tint : BasicColor, target : Double, effect : String) : Unit = {
        if (this.running_GDFlash && !this.effect.equals(effect)) {
            this.stop(layer, state)
        }
        if (!this.running_GDFlash) {
            this.color = layer.gdObject.basicColor
            this.opacity = layer.gdObject.opacity
            this.original = (if (this.kind.equals("FlashEffect")) _root_.java.lang.Boolean.parseBoolean(state.effects(layer).getOrDefault(effect, "false")) else layer.isVisible())
            this.running_GDFlash = true
            this.elapsed = 0
        }
        this.tint = tint
        this.effect = effect
        this.target = Math.max(0, Math.min(255, target))
        this.duration = (if (seconds > 0) this.elapsed + Math.max(1L, Math.round(seconds * 1000)) else 0)
        this.step(layer, state, 0)
    }

    def stop(layer : GDGameLayer, state : GDInstructionState) : Unit = {
        if (this.running_GDFlash) {
            this.running_GDFlash = false
            this.apply(layer, state, false, 0)
        }
    }

    def step(layer : GDGameLayer, state : GDInstructionState, delta : Long) : Unit = {
        if (!this.running_GDFlash) {
            return
        }
        this.elapsed += delta
        if ((this.duration > 0) && (this.elapsed >= this.duration)) {
            this.stop(layer, state)
            return
        }
        val phase : Double = (this.elapsed / Math.max(1.0, 1000 * this.halfPeriod)) % 2
        val t : Double = (if (phase <= 1) phase else 2 - phase)
        val ease : Double = (if (t < 0.5) ((4 * t) * t) * t else 1 - (((4 * (1 - t)) * (1 - t)) * (1 - t)))
        this.apply(layer, state, phase < 1, ease)
    }

    private def apply(layer : GDGameLayer, state : GDInstructionState, on : Boolean, ease : Double) : Unit = {
        this.kind match {
            case "Flash" => {
                layer.setVisible(on != this.original)

            }
            case "FlashColor" => {
                layer.gdObject.basicColor = (if (on) this.tint else this.color)
                layer.setBasicColor(layer.gdObject.basicColor)

            }
            case "FlashOpacity" => {
                layer.gdObject.opacity = (this.opacity + ((this.target - this.opacity) * ease)).toFloat
                layer.updateGDObject(0)

            }
            case "FlashEffect" => {
                state.effects(layer).put(this.effect, _root_.java.lang.Boolean.toString(on != this.original))

            }
            case _ => {
            }
        }
    }

}

object GDFlash {
}


