
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import org.allbinary.util.BasicArrayList
import org.allbinary.game.layer.GDGameLayer
import java.util.WeakHashMap

open class GDPanelControls : java.lang.Object {
    constructor() : super()

    private val values: WeakHashMap<GDGameLayer?, GDPanelControls.Range?> = WeakHashMap<GDGameLayer?, GDPanelControls.Range?>()

    private val pending: WeakHashMap<GDGameLayer?, Double?> = WeakHashMap<GDGameLayer?, Double?>()

    open class Range : java.lang.Object {
        @JvmField var min: Double = 0.0

        @JvmField var max: Double = 0.0

        @JvmField var step: Double = 0.0

        @JvmField var value: Double = 0.0

        @JvmField var percent: Int = 0

        constructor(min: Double, max: Double, step: Double) : super() {
            this.min = min
            this.max = max
            this.step = step
        }

        open fun assign(layer: GDGameLayer?, input: Double) {
            val normalized: Double = if (this.step > 0.0) this.min + Math.round((input - this.min) / this.step).toDouble() * this.step else input
            this.value = Math.max(this.min, Math.min(this.max, normalized))
            this.percent = if (this.max > this.min) Math.round((this.value - this.min) * 100.0 / (this.max - this.min)).toInt() else 0
            layer!!.setValue(this.percent)
        }

    }

    open fun update(state: GDInstructionState?, sliders: BasicArrayList?, min: Double, max: Double, step: Double, initial: Double) {
        var i: Int = 0
        var first = true
        while (true) {
            if (first) {
                first = false
            } else {
                i++
            }
            if (!(i < sliders!!.size())) {
                break
            }
            val slider: GDGameLayer = sliders!!.get(i) as GDGameLayer
            if (!this.values.containsKey(slider)) {
                val range: GDPanelControls.Range = GDPanelControls.Range(min, max, step)
                this.values.put(slider, range)
                range.assign(slider, if (this.pending.containsKey(slider)) this.pending.remove(slider)!! else initial)
            }
            val range_1: GDPanelControls.Range? = this.values.get(slider)
            if (!state!!.enabled(slider, "PanelSpriteSlider")) {
                if (slider.Value() != range_1!!.percent) {
                    slider.setValue(range_1!!.percent)
                }
                continue
            }
            if (state!!.pressing(slider)) {
                val x: Int = state!!.pressingX(slider)
                val width: Int = Math.max(1, slider.getX2() - slider.getXP())
                range_1!!.assign(slider, min + (max - min) * (x - slider.getXP()).toDouble() / width.toDouble())
            } else if (slider.Value() != range_1!!.percent) {
                range_1!!.assign(slider, min + (max - min) * slider.Value().toDouble() / 100.0)
            }
        }
    }

    open fun set(layer: GDGameLayer?, value: Double) {
        if (this.values.containsKey(layer)) {
            this.values.get(layer)!!.assign(layer, value)
        } else {
            this.pending.put(layer, value)
        }
    }

    open fun get(layer: GDGameLayer?): Double {
        return if (this.values.containsKey(layer)) this.values.get(layer)!!.value else layer!!.Value().toDouble()
    }

    open fun reset() {
        this.values.clear()
        this.pending.clear()
    }

}


