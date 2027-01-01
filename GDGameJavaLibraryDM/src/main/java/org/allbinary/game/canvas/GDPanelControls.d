// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDPanelControls;

import jall;
static import java_util_WeakHashMap;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_canvas_GDInstructionState;

//Translate panel slider limits and steps to the native 0..100 thumb position.
final class GDPanelControls : JObjectBase
{
    alias WeakHashMap = java_util_WeakHashMap.WeakHashMap;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private WeakHashMap values; alias values_jfield = values;
    private WeakHashMap pending; alias pending_jfield = pending;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDPanelControls()
{
    this.values = new WeakHashMap();
    this.pending = new WeakHashMap();
}

this()
{
    this.jfields_GDPanelControls();
}
    

    void update(GDInstructionState state, BasicArrayList sliders, double min, double max, double step, double initial)
    {
        for (int i = 0; i < sliders.size(); i++) {
            GDGameLayer slider = jcast!(GDGameLayer)(sliders.get(i));
            if (!this.values.containsKey(slider)) {
                GDPanelControls.Range range = new GDPanelControls.Range(min, max, step);
                this.values.put(slider, range);
                range.assign(slider, (this.pending.containsKey(slider) ? (jcast!(Double)(this.pending.remove(slider))).doubleValue() : initial));
            }
            GDPanelControls.Range range = jcast!(GDPanelControls.Range)(this.values.get(slider));
            if (!state.enabled(slider, "PanelSpriteSlider")) {
                if (slider.Value() != range.percent) {
                    slider.setValue(range.percent);
                }
                continue;
            }
            if (state.pressing(slider)) {
                int x = state.pressingX(slider);
                int width = Math.max(1, slider.getX2() - slider.getXP());
                range.assign(slider, min + (max - min) * cast(double) ((x - slider.getXP())) / cast(double) (width));
            } else if (slider.Value() != range.percent) {
                range.assign(slider, min + (max - min) * cast(double) (slider.Value()) / 100.0);
            }
        }
    }
    

    void set(GDGameLayer layer, double value)
    {
        if (this.values.containsKey(layer)) {
            (jcast!(GDPanelControls.Range)(this.values.get(layer))).assign(layer, value);
        } else {
            this.pending.put(layer, Double.valueOf(value));
        }
    }
    

    double get(GDGameLayer layer)
    {
        return (this.values.containsKey(layer) ? (jcast!(GDPanelControls.Range)(this.values.get(layer))).value_jfield : layer.Value());
    }
    

    void reset()
    {
        this.values.clear();
        this.pending.clear();
    }

    static final class Range : JObjectBase
    {
        double min = 0; alias min_jfield = min;
        double max = 0; alias max_jfield = max;
        double step = 0; alias step_jfield = step;
        double value = 0; alias value_jfield = value;
        int percent; alias percent_jfield = percent;
        

        this(double min, double max, double step)
        {
            this.min = min;
            this.max = max;
            this.step = step;
        }
        

        void assign(GDGameLayer layer, double input)
        {
            double normalized = (this.step > 0.0 ? this.min + Math.round((input - this.min) / this.step) * this.step : input);
            this.value_jfield = Math.max(this.min, Math.min(this.max, normalized));
            this.percent = (this.max > this.min ? jprim!(int)(Math.round((this.value_jfield - this.min) * 100.0 / (this.max - this.min))) : 0);
            layer.setValue(this.percent);
        }
    }
}

