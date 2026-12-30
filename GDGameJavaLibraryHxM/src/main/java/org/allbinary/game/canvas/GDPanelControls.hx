// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;

// Translate panel slider limits and steps to the native 0..100 thumb position. 
@:allow(org.allbinary.game.canvas) class GDPanelControls {
    private final values : WeakHashMap<GDGameLayer, GDPanelControls_Range> = new WeakHashMap();
    private final pending : WeakHashMap<GDGameLayer, Null<Float>> = new WeakHashMap();
    public function update(state : GDInstructionState, sliders : BasicArrayList, min : Float, max : Float, step : Float, initial : Float) : Void {
        for (i in 0...sliders.size()) {
            final slider : GDGameLayer = (cast sliders.get(i) : GDGameLayer);
            if (!this.values.containsKey(slider)) {
                final range : GDPanelControls_Range = new GDPanelControls_Range(min, max, step);
                this.values.put(slider, range);
                range.assign(slider, (this.pending.containsKey(slider) ? this.pending.remove(slider) : initial));
            }
            final range : GDPanelControls_Range = this.values.get(slider);
            if (!state.enabled(slider, "PanelSpriteSlider")) {
                if (slider.Value() != range.percent) {
                    slider.setValue(range.percent);
                }
                continue;
            }
            if (state.pressing(slider)) {
                final x : Int = state.pressingX(slider);
                final width : Int = jre.lang.JavaMath.max(1, slider.getX2() - slider.getXP());
                range.assign(slider, min + (max - min) * (x - slider.getXP()) / width);
            } else if (slider.Value() != range.percent) {
                range.assign(slider, min + (max - min)* jre.lang.JavaNumber.toFloat(slider.Value()) / 100.0);
            }
        }
    }

    public function set(layer : GDGameLayer, value : Float) : Void {
        if (this.values.containsKey(layer)) {
            this.values.get(layer).assign(layer, value);
        } else {
            this.pending.put(layer, value);
        }
    }

    public function get(layer : GDGameLayer) : Float {
        return (this.values.containsKey(layer) ? this.values.get(layer).value : layer.Value());
    }

    public function reset() : Void {
        this.values.clear();
        this.pending.clear();
    }

    public function new() {
    }
}

