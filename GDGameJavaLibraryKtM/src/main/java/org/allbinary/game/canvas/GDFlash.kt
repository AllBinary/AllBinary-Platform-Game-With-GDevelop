
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.graphics.color.BasicColor
import org.allbinary.game.layer.GDGameLayer

open class GDFlash : java.lang.Object {
    private var kind: String? = null

    private var halfPeriod: Double = 0.0

    private var elapsed: Long = 0L

    private var duration: Long = 0L

    private var running: Boolean = false

    private var original: Boolean = false

    private var opacity: Float = 0.0f

    private var target: Double = 0.0

    private var color: BasicColor? = null

    private var tint: BasicColor? = null

    private var effect: String? = ""

    constructor(kind: String?, period: Double) : super() {
        this.kind = kind
        this.halfPeriod = period
    }

    open fun running(): Boolean {
        return this.running
    }

    open fun period(): Double {
        return this.halfPeriod
    }

    open fun period(seconds: Double) {
        this.halfPeriod = Math.max(0.001, seconds)
    }

    open fun start(layer: GDGameLayer?, state: GDInstructionState?, seconds: Double, tint: BasicColor?, target: Double, effect: String?) {
        if (this.running && !this.effect!!.equals(effect)) {
            this.stop(layer, state)
        }
        if (!this.running) {
            this.color = layer!!.gdObject.basicColor
            this.opacity = layer!!.gdObject.opacity
            this.original = if (this.kind!!.equals("FlashEffect")) java.lang.Boolean.parseBoolean(state!!.effects(layer)!!.getOrDefault(effect, "false")) else layer!!.isVisible()
            this.running = true
            this.elapsed = 0L
        }
        this.tint = tint
        this.effect = effect
        this.target = Math.max(0.0, Math.min(255.0, target))
        this.duration = if (seconds > 0.0) this.elapsed + Math.max(1L, Math.round(seconds * 1000.0)) else 0L
        this.step(layer, state, 0L)
    }

    open fun stop(layer: GDGameLayer?, state: GDInstructionState?) {
        if (this.running) {
            this.running = false
            this.apply(layer, state, false, 0.0)
        }
    }

    open fun step(layer: GDGameLayer?, state: GDInstructionState?, delta: Long) {
        if (!this.running) {
            return
        }
        this.elapsed += delta
        if (this.duration > 0L && this.elapsed >= this.duration) {
            this.stop(layer, state)
            return
        }
        val phase: Double = this.elapsed.toDouble() / Math.max(1.0, 1000.0 * this.halfPeriod) % 2.0
        val t: Double = if (phase <= 1.0) phase else 2.0 - phase
        val ease: Double = if (t < 0.5) 4.0 * t * t * t else 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t)
        this.apply(layer, state, (phase < 1.0), ease)
    }

    private fun apply(layer: GDGameLayer?, state: GDInstructionState?, on: Boolean, ease: Double) {
        when (this.kind!!) {
            "Flash" -> {
                layer!!.setVisible(on != this.original)
            }
            "FlashColor" -> {
                layer!!.gdObject.basicColor = if (on) this.tint else this.color
                layer!!.setBasicColor(layer!!.gdObject.basicColor)
            }
            "FlashOpacity" -> {
                layer!!.gdObject.opacity = (this.opacity.toDouble() + (this.target - this.opacity.toDouble()) * ease).toFloat()
                layer!!.updateGDObject(0L)
            }
            "FlashEffect" -> {
                state!!.effects(layer)!!.put(this.effect, java.lang.Boolean.toString(on != this.original))
            }
            else -> {
            }
        }
    }

}


