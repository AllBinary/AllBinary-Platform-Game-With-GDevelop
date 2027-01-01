// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.game.canvas;

// Translate panel slider limits and steps to the native 0..100 thumb position. 
public class GDPanelControls
{
    private readonly WeakHashMap<GDGameLayer, Range> values = new WeakHashMap<GDGameLayer, Range>();
    private readonly WeakHashMap<GDGameLayer, double?> pending = new WeakHashMap<GDGameLayer, double?>();
    public class Range
    {
        public readonly double min;
        public readonly double max;
        public readonly double step;
        public double value = 0.0;
        public int percent = 0;
        public Range(double min, double max, double step)
        {
            this.min = min;
            this.max = max;
            this.step = step;
        }

        public virtual void assign(GDGameLayer layer, double input)
        {
            double normalized = (this.step > 0.0 ? this.min + global::java.lang.JavaMath.round((input - this.min) / this.step) * this.step : input);
            this.value = Math.Max(this.min, Math.Min(this.max, normalized));
            this.percent = (this.max > this.min ? ((int) global::java.lang.JavaMath.round((this.value - this.min) * 100.0 / (this.max - this.min))) : 0);
            layer.setValue(this.percent);
        }

    }
    public virtual void update(GDInstructionState state, BasicArrayList sliders, double min, double max, double step, double initial)
    {
        for (int i = 0; i < sliders.size(); i++) {
            GDGameLayer slider = ((GDGameLayer) sliders.get(i));
            if (!this.values.containsKey(slider)) {
                Range range_swtLocal0 = new Range(min, max, step);
                this.values.put(slider, range_swtLocal0);
                range_swtLocal0.assign(slider, (this.pending.containsKey(slider) ? ((double) this.pending.remove(slider)) : initial));
            }
            Range range_swtLocal1 = this.values.get(slider);
            if (!state.enabled(slider, "PanelSpriteSlider")) {
                if (slider.Value() != range_swtLocal1.percent) {
                    slider.setValue(range_swtLocal1.percent);
                }
                continue;
            }
            if (state.pressing(slider)) {
                int x = state.pressingX(slider);
                int width = Math.Max(1, slider.getX2() - slider.getXP());
                range_swtLocal1.assign(slider, min + JavaOps.div((max - min) * (x - slider.getXP()), width));
            } else if (slider.Value() != range_swtLocal1.percent) {
                range_swtLocal1.assign(slider, min + (max - min) * slider.Value() / 100.0);
            }
        }
    }

    public virtual void set(GDGameLayer layer, double value)
    {
        if (this.values.containsKey(layer)) {
            this.values.get(layer).assign(layer, value);
        } else {
            this.pending.put(layer, value);
        }
    }

    public virtual double get(GDGameLayer layer)
    {
        return (this.values.containsKey(layer) ? this.values.get(layer).value : layer.Value());
    }

    public virtual void reset()
    {
        this.values.clear();
        this.pending.clear();
    }

}

