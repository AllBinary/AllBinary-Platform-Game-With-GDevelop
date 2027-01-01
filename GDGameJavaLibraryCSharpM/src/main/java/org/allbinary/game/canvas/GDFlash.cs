// Generated Code Do Not Modify

using System;
using System.Linq;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using BasicColor = org.allbinary.graphics.color.BasicColor;

namespace org.allbinary.game.canvas;

// One running flash per behavior and object, advanced in layer time. 
public class GDFlash
{
    private readonly string kind;
    private double halfPeriod;
    private long elapsed = 0L;
    private long duration = 0L;
    private bool runningField = false;
    private bool original = false;
    private float opacity = 0f;
    private double target = 0.0;
    private BasicColor color = null;
    private BasicColor tint = null;
    private string effect = "";
    public GDFlash(string kind, double period)
    {
        this.kind = kind;
        this.halfPeriod = period;
    }

    public virtual bool running()
    {
        return this.runningField;
    }

    public virtual double period()
    {
        return this.halfPeriod;
    }

    public virtual void period(double seconds)
    {
        this.halfPeriod = Math.Max(0.001, seconds);
    }

    // throws Exception
    public virtual void start(GDGameLayer layer, GDInstructionState state, double seconds, BasicColor tint, double target, string effect)
    {
        if (this.runningField && !this.effect.Equals(effect)) {
            this.stop(layer, state);
        }
        if (!this.runningField) {
            this.color = layer.gdObject.basicColor;
            this.opacity = layer.gdObject.opacity;
            this.original = (this.kind.Equals("FlashEffect") ? JavaOps.parseBoolean(state.effects(layer).getOrDefault(effect, "false")) : layer.isVisible());
            this.runningField = true;
            this.elapsed = 0L;
        }
        this.tint = tint;
        this.effect = effect;
        this.target = Math.Max(0, Math.Min(255, target));
        this.duration = (seconds > 0.0 ? this.elapsed + Math.Max(1L, global::java.lang.JavaMath.round(seconds * 1000.0)) : 0);
        this.step(layer, state, 0);
    }

    // throws Exception
    public virtual void stop(GDGameLayer layer, GDInstructionState state)
    {
        if (this.runningField) {
            this.runningField = false;
            this.apply(layer, state, false, 0);
        }
    }

    // throws Exception
    public virtual void step(GDGameLayer layer, GDInstructionState state, long delta)
    {
        if (!this.runningField) {
            return;
        }
        this.elapsed += delta;
        if (this.duration > 0L && this.elapsed >= this.duration) {
            this.stop(layer, state);
            return;
        }
        double phase = JavaOps.div(this.elapsed, Math.Max(1.0, 1000.0 * this.halfPeriod)) % 2;
        double t = (phase <= 1.0 ? phase : 2.0 - phase);
        double ease = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        this.apply(layer, state, phase < 1.0, ease);
    }

    // throws Exception
    private void apply(GDGameLayer layer, GDInstructionState state, bool on, double ease)
    {
        switch (this.kind) {
            case "Flash":
                layer.setVisible(on != this.original);
                break;
            case "FlashColor":
                layer.gdObject.basicColor = (on ? this.tint : this.color);
                layer.setBasicColor(layer.gdObject.basicColor);
                break;
            case "FlashOpacity":
                layer.gdObject.opacity = ((float) (((double) this.opacity) + (this.target - ((double) this.opacity)) * ease));
                layer.updateGDObject(0);
                break;
            case "FlashEffect":
                state.effects(layer).put(this.effect, JavaText.valueOf(on != this.original));
                break;
        }
    }

}

