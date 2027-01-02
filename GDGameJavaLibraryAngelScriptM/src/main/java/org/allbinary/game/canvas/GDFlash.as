// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// One running flash per behavior and object, advanced in layer time. 
class GDFlash : JObjectBase
{
    string kind_GDFlash;
    double halfPeriod_GDFlash;
    int64 elapsed_GDFlash;
    int64 duration_GDFlash;
    bool running_GDFlash;
    bool original_GDFlash;
    float opacity_GDFlash;
    double target_GDFlash;
    BasicColor@ color_GDFlash;
    BasicColor@ tint_GDFlash;
    string effect_GDFlash;

    // Java field initializers run after the super constructor
    void jfields_GDFlash()
    {
    
    
    
    
    
    
    
    
    
    
    this.effect_GDFlash = "";
    }
    

    GDFlash@ jinit_GDFlash(string kind, double period)
    {
        this.jfields_GDFlash();
        this.kind_GDFlash = kind;
        this.halfPeriod_GDFlash = period;
        return this;
    }
    

    bool running()
    {
        return this.running_GDFlash;
    }
    

    double period()
    {
        return this.halfPeriod_GDFlash;
    }
    

    void period(double seconds)
    {
        this.halfPeriod_GDFlash = Math::max((4611686018427388.0 / 1125899906842624.0 / 4096.0), seconds);
    }
    

    void start(GDGameLayer@ layer, GDInstructionState@ state, double seconds, BasicColor@ tint, double target, string effect)
    {
        if (this.running_GDFlash && !(this.effect_GDFlash == effect)) {
            this.stop(layer, state);
        }
        if (!this.running_GDFlash) {
            @this.color_GDFlash = layer.gdObject.basicColor;
            this.opacity_GDFlash = layer.gdObject.opacity;
            this.original_GDFlash = ((this.kind_GDFlash == "FlashEffect") ? Boolean::parseBoolean(jstringOf(state.effects(layer).getOrDefault(effect, "false"))) : layer.isVisible());
            this.running_GDFlash = true;
            this.elapsed_GDFlash = 0;
        }
        @this.tint_GDFlash = tint;
        this.effect_GDFlash = effect;
        this.target_GDFlash = Math::max(0, Math::min(255, target));
        this.duration_GDFlash = (0.0 < seconds ? this.elapsed_GDFlash + Math::max(int64(1), Math::round(seconds * 1000.0)) : 0);
        this.step(layer, state, 0);
    }
    

    void stop(GDGameLayer@ layer, GDInstructionState@ state)
    {
        if (this.running_GDFlash) {
            this.running_GDFlash = false;
            this.apply(layer, state, false, 0);
        }
    }
    

    void step(GDGameLayer@ layer, GDInstructionState@ state, int64 delta)
    {
        if (!this.running_GDFlash) {
            return;
        }
        this.elapsed_GDFlash += delta;
        if (this.duration_GDFlash > 0 && this.elapsed_GDFlash >= this.duration_GDFlash) {
            this.stop(layer, state);
            return;
        }
        double phase = this.elapsed_GDFlash / Math::max(1.0, 1000.0 * this.halfPeriod_GDFlash) % 2;
        double t = (phase <= 1.0 ? phase : 2.0 - phase);
        double ease = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        this.apply(layer, state, phase < 1.0, ease);
    }
    

    void apply(GDGameLayer@ layer, GDInstructionState@ state, bool on, double ease)
    {
        { string jswitch0 = this.kind_GDFlash; int jcase0 = -1;
        if (jswitch0 == "Flash") { jcase0 = 0; } else if (jswitch0 == "FlashColor") { jcase0 = 1; } else if (jswitch0 == "FlashOpacity") { jcase0 = 2; } else if (jswitch0 == "FlashEffect") { jcase0 = 3; }
        switch (jcase0) {
        case 0:
                layer.setVisible(on != this.original_GDFlash);
                break;
        case 1:
                @layer.gdObject.basicColor = (on ? this.tint_GDFlash : this.color_GDFlash);
                layer.setBasicColor(layer.gdObject.basicColor);
                break;
        case 2:
                layer.gdObject.opacity = float((double(this.opacity_GDFlash) + (this.target_GDFlash - double(this.opacity_GDFlash)) * ease));
                layer.updateGDObject(0);
                break;
        case 3: {
                auto jo1 = state.effects(layer); auto jo2 = this.effect_GDFlash; jo1.put(jo2, jbox(Boolean::toString(on != this.original_GDFlash)));
                break;
            }
        } }
    }
}

