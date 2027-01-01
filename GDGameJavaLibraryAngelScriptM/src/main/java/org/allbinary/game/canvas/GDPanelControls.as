// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Translate panel slider limits and steps to the native 0..100 thumb position. 
class GDPanelControls : JObjectBase
{
    WeakHashMap@ values_GDPanelControls;
    WeakHashMap@ pending_GDPanelControls;

    // Java field initializers run after the super constructor
    void jfields_GDPanelControls()
    {
    @this.values_GDPanelControls = WeakHashMap().jinit_WeakHashMap();
    @this.pending_GDPanelControls = WeakHashMap().jinit_WeakHashMap();
    }

    GDPanelControls@ jinit_GDPanelControls()
    {
        this.jfields_GDPanelControls();
        return this;
    }
    

    void update(GDInstructionState@ state, BasicArrayList@ sliders, double min, double max, double step, double initial)
    {
        for (int i = 0; i < sliders.size(); i++) {
            GDGameLayer@ slider = cast<GDGameLayer>(sliders.get(i));
            if (!this.values_GDPanelControls.containsKey(slider)) {
                GDPanelControls_Range@ range = GDPanelControls_Range().jinit_GDPanelControls_Range(min, max, step);
                this.values_GDPanelControls.put(slider, range);
                range.assign(slider, (this.pending_GDPanelControls.containsKey(slider) ? (cast<JDouble>(this.pending_GDPanelControls.remove(slider))).doubleValue() : initial));
            }
            GDPanelControls_Range@ range = cast<GDPanelControls_Range>(this.values_GDPanelControls.get(slider));
            if (!state.enabled(slider, "PanelSpriteSlider")) {
                if (slider.Value() != range.percent) {
                    slider.setValue(range.percent);
                }
                continue;
            }
            if (state.pressing(slider)) {
                int x = state.pressingX(slider);
                int width = Math::max(1, slider.getX2() - slider.getXP());
                range.assign(slider, min + (double(width) == 0 ? jdiv(double(width), (max - min) * double((x - slider.getXP()))) : (max - min) * double((x - slider.getXP())) / double(width)));
            } else if (slider.Value() != range.percent) {
                range.assign(slider, min + (max - min) * double(slider.Value()) / 100.0);
            }
        }
    }
    

    void set(GDGameLayer@ layer, double value)
    {
        if (this.values_GDPanelControls.containsKey(layer)) {
            (cast<GDPanelControls_Range>(this.values_GDPanelControls.get(layer))).assign(layer, value);
        } else {
            this.pending_GDPanelControls.put(layer, Double::valueOf(value));
        }
    }
    

    double get(GDGameLayer@ layer)
    {
        return (this.values_GDPanelControls.containsKey(layer) ? (cast<GDPanelControls_Range>(this.values_GDPanelControls.get(layer))).value : layer.Value());
    }
    

    void reset()
    {
        this.values_GDPanelControls.clear();
        this.pending_GDPanelControls.clear();
    }
}

class GDPanelControls_Range : JObjectBase
{
    double min;
    double max;
    double step;
    double value;
    int percent;
        

        GDPanelControls_Range@ jinit_GDPanelControls_Range(double min, double max, double step)
        {
            this.min = min;
            this.max = max;
            this.step = step;
            return this;
        }
        

        void assign(GDGameLayer@ layer, double input)
        {
            double normalized = (0.0 < this.step ? this.min + Math::round((this.step == 0 ? jdiv(this.step, (input - this.min)) : (input - this.min) / this.step)) * this.step : input);
            this.value = Math::max(this.min, Math::min(this.max, normalized));
            this.percent = (this.min < this.max ? int(Math::round(jdiv((this.max - this.min), (this.value - this.min) * 100.0))) : 0);
            layer.setValue(this.percent);
        }
}

