// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDFlash;

import jall;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_game_canvas_GDInstructionState;

//One running flash per behavior and object, advanced in layer time.
final class GDFlash : JObjectBase
{
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    private string kind; alias kind_jfield = kind;
    private double halfPeriod = 0; alias halfPeriod_jfield = halfPeriod;
    private long elapsed; alias elapsed_jfield = elapsed;
    private long duration; alias duration_jfield = duration;
    private bool running_jfield;
    private bool original; alias original_jfield = original;
    private float opacity = 0; alias opacity_jfield = opacity;
    private double target = 0; alias target_jfield = target;
    private BasicColor color; alias color_jfield = color;
    private BasicColor tint; alias tint_jfield = tint;
    private string effect = ""; alias effect_jfield = effect;
    

    this(string kind, double period)
    {
        this.kind = kind;
        this.halfPeriod = period;
    }
    

    bool running()
    {
        return this.running_jfield;
    }
    

    double period()
    {
        return this.halfPeriod;
    }
    

    void period(double seconds)
    {
        this.halfPeriod = Math.max(0.001, seconds);
    }
    

    void start(GDGameLayer layer, GDInstructionState state, double seconds, BasicColor tint, double target, string effect)
    {
        if (this.running_jfield && !jstring_equals(this.effect, effect)) {
            this.stop(layer, state);
        }
        if (!this.running_jfield) {
            this.color_jfield = layer.gdObject.basicColor;
            this.opacity = layer.gdObject.opacity;
            this.original = (jstring_equals(this.kind, "FlashEffect") ? Boolean.parseBoolean(jstringOf(state.effects(layer).getOrDefault(effect, "false"))) : layer.isVisible());
            this.running_jfield = true;
            this.elapsed = 0L;
        }
        this.tint_jfield = tint;
        this.effect = effect;
        this.target_jfield = Math.max(0, Math.min(255, target));
        this.duration = (seconds > 0.0 ? this.elapsed + Math.max(1L, Math.round(seconds * 1000.0)) : 0);
        this.step(layer, state, 0);
    }
    

    void stop(GDGameLayer layer, GDInstructionState state)
    {
        if (this.running_jfield) {
            this.running_jfield = false;
            this.apply(layer, state, false, 0);
        }
    }
    

    void step(GDGameLayer layer, GDInstructionState state, long delta)
    {
        if (!this.running_jfield) {
            return;
        }
        this.elapsed += delta;
        if (this.duration > 0L && this.elapsed >= this.duration) {
            this.stop(layer, state);
            return;
        }
        double phase = jdiv(this.elapsed, Math.max(1.0, 1000.0 * this.halfPeriod)) % 2;
        double t = (phase <= 1.0 ? phase : 2.0 - phase);
        double ease = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        this.apply(layer, state, phase < 1.0, ease);
    }
    

    private void apply(GDGameLayer layer, GDInstructionState state, bool on, double ease)
    {
        switch (this.kind) {
        case "Flash": {
                layer.setVisible(on != this.original);
                break;
        }
        case "FlashColor": {
                layer.gdObject.basicColor = (on ? this.tint_jfield : this.color_jfield);
                layer.setBasicColor(layer.gdObject.basicColor);
                break;
        }
        case "FlashOpacity": {
                layer.gdObject.opacity = cast(float) ((cast(double) (this.opacity) + (this.target_jfield - cast(double) (this.opacity)) * ease));
                layer.updateGDObject(0);
                break;
        }
        case "FlashEffect": {
                state.effects(layer).put(this.effect, jbox(Boolean.toString(on != this.original)));
                break;
        }
        default: break;
        }
    }
}

