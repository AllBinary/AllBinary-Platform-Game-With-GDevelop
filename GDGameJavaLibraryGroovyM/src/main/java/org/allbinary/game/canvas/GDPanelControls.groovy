/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;

/** Translate panel slider limits and steps to the native 0..100 thumb position. */
@groovy.transform.CompileStatic
public final class GDPanelControls {
    private final WeakHashMap<GDGameLayer, Range> values = new WeakHashMap<>();

    private final WeakHashMap<GDGameLayer, Double> pending = new WeakHashMap<>();

    private static final class Range {
        @groovy.transform.PackageScope final double min;

        @groovy.transform.PackageScope final double max;

        @groovy.transform.PackageScope final double step;

        @groovy.transform.PackageScope double value;

        @groovy.transform.PackageScope int percent;

        Range(final double min, final double max, final double step) {
            this.@min = min;
            this.@max = max;
            this.@step = step;
        }

        @groovy.transform.PackageScope void assign(final GDGameLayer layer, final double input) {
            final double normalized = this.step > 0 ? this.min + Math.round((input - this.min) / this.step) * this.step : input;
            this.@value = Math.max(this.min, Math.min(this.max, normalized));
            this.@percent = this.max > this.min ? ((int) Math.round((this.value - this.min) * 100 / (this.max - this.min))) : 0;
            layer.setValue(this.percent);
        }

    }

    public void update(final GDInstructionState state, final BasicArrayList sliders, final double min, final double max, final double step, final double initial) {
        for (int i = 0; i < sliders.size(); i++) {
            final GDGameLayer slider = ((GDGameLayer) sliders.get(i));
            if (!this.values.containsKey(slider)) {
                final Range range = new Range(min, max, step);
                this.values.put(slider, range);
                range.assign(slider, this.pending.containsKey(slider) ? this.pending.remove(slider) : initial);
            }
            final Range range = this.values.get(slider);
            if (!state.enabled(slider, 'PanelSpriteSlider')) {
                if (slider.Value() != range.@percent) {
                    slider.setValue(range.@percent);
                }
                continue;
            }
            if (state.pressing(slider)) {
                final int x = state.pressingX(slider);
                final int width = Math.max(1, slider.getX2() - slider.getXP());
                range.assign(slider, min + (max - min) * (x - slider.getXP()) / width);
            } else if (slider.Value() != range.@percent) {
                range.assign(slider, min + (max - min) * slider.Value() / 100.0d);
            }
        }
    }

    @groovy.transform.PackageScope void set(final GDGameLayer layer, final double value) {
        if (this.values.containsKey(layer)) {
            this.values.get(layer).assign(layer, value);
        } else {
            this.pending.put(layer, value);
        }
    }

    @groovy.transform.PackageScope double get(final GDGameLayer layer) {
        return this.values.containsKey(layer) ? this.values.get(layer).@value : layer.Value();
    }

    @groovy.transform.PackageScope void reset() {
        this.values.clear();
        this.pending.clear();
    }

}


