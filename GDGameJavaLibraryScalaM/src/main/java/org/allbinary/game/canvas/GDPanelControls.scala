/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.java.util.WeakHashMap
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.util.BasicArrayList

/** Translate panel slider limits and steps to the native 0..100 thumb position. */
final class GDPanelControls {
    import _root_.org.allbinary.game.canvas.GDPanelControls.{*}

    private val values : WeakHashMap[GDGameLayer, Range] = new WeakHashMap()

    private val pending : WeakHashMap[GDGameLayer, _root_.java.lang.Double] = new WeakHashMap()

    def update(state : GDInstructionState, sliders : BasicArrayList, min : Double, max : Double, step : Double, initial : Double) : Unit = {

        {
            var i : Int = 0
            while (i < sliders.size()) {
                scala.util.boundary { (continue_N85864 : scala.util.boundary.Label[Unit]) ?=>
                    val slider : GDGameLayer = sliders.get(i).asInstanceOf[GDGameLayer]
                    if (!this.values.containsKey(slider)) {
                        val range : Range = new Range(min, max, step)
                        this.values.put(slider, range)
                        range.assign(slider, (if (this.pending.containsKey(slider)) this.pending.remove(slider) else initial))
                    }
                    val range : Range = this.values.get(slider)
                    if (!state.enabled(slider, "PanelSpriteSlider")) {
                        if (slider.Value() != range.percent) {
                            slider.setValue(range.percent)
                        }
                        scala.util.boundary.break()(using continue_N85864)
                    }
                    if (state.pressing(slider)) {
                        val x : Int = state.pressingX(slider)
                        val width : Int = Math.max(1, slider.getX2() - slider.getXP())
                        range.assign(slider, min + (((max - min) * (x - slider.getXP())) / width))
                    } else if (slider.Value() != range.percent) {
                        range.assign(slider, min + (((max - min) * slider.Value()) / 100.0))
                    }
                }
                i += 1
            }
        }
    }

    def set(layer : GDGameLayer, value : Double) : Unit = {
        if (this.values.containsKey(layer)) {
            this.values.get(layer).assign(layer, value)
        } else {
            this.pending.put(layer, _root_.java.lang.Double.valueOf(value))
        }
    }

    def get(layer : GDGameLayer) : Double = {
        return (if (this.values.containsKey(layer)) this.values.get(layer).value else layer.Value().toDouble)
    }

    def reset() : Unit = {
        this.values.clear()
        this.pending.clear()
    }

}

object GDPanelControls {
    final class Range(param_min : Double, param_max : Double, param_step : Double) {

        var min : Double = scala.compiletime.uninitialized

        var max : Double = scala.compiletime.uninitialized

        var step : Double = scala.compiletime.uninitialized

        var value : Double = scala.compiletime.uninitialized

        var percent : Int = scala.compiletime.uninitialized

        //Constructor
        {
            val min : Double = param_min
            val max : Double = param_max
            val step : Double = param_step
            this.min = min
            this.max = max
            this.step = step
        }

        def assign(layer : GDGameLayer, input : Double) : Unit = {
            val normalized : Double = (if (this.step > 0) this.min + (Math.round((input - this.min) / this.step) * this.step) else input)
            this.value = Math.max(this.min, Math.min(this.max, normalized))
            this.percent = (if (this.max > this.min) Math.round(((this.value - this.min) * 100) / (this.max - this.min)).toInt else 0)
            layer.setValue(this.percent)
        }

    }

}


