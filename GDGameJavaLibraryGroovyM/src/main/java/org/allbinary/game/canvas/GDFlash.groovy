/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.graphics.color.BasicColor;

/** One running flash per behavior and object, advanced in layer time. */
@groovy.transform.CompileStatic
public final class GDFlash {
    private final String kind;

    private double halfPeriod;

    private long elapsed;

    private long duration;

    private boolean running;

    private boolean original;

    private float opacity;

    private double target;

    private BasicColor color;

    private BasicColor tint;

    private String effect = '';

    GDFlash(final String kind, final double period) {
        this.@kind = kind;
        this.@halfPeriod = period;
    }

    @groovy.transform.PackageScope boolean running() {
        return this.running;
    }

    @groovy.transform.PackageScope double period() {
        return this.halfPeriod;
    }

    @groovy.transform.PackageScope void period(final double seconds) {
        this.@halfPeriod = Math.max(0.001d, seconds);
    }

    @groovy.transform.PackageScope void start(final GDGameLayer layer, final GDInstructionState state, final double seconds, final BasicColor tint, final double target, final String effect) throws Exception {
        if (this.running && !this.effect.equals(effect)) {
            this.stop(layer, state);
        }
        if (!this.running) {
            this.@color = layer.@gdObject.@basicColor;
            this.@opacity = layer.@gdObject.@opacity;
            this.@original = this.kind.equals('FlashEffect') ? Boolean.parseBoolean(state.effects(layer).getOrDefault(effect, 'false')) : layer.isVisible();
            this.@running = true;
            this.@elapsed = 0;
        }
        this.@tint = tint;
        this.@effect = effect;
        this.@target = Math.max(0, Math.min(255, target));
        this.@duration = seconds > 0 ? this.elapsed + Math.max(1L, Math.round(seconds * 1000)) : 0;
        this.step(layer, state, 0);
    }

    @groovy.transform.PackageScope void stop(final GDGameLayer layer, final GDInstructionState state) throws Exception {
        if (this.running) {
            this.@running = false;
            this.apply(layer, state, false, 0);
        }
    }

    @groovy.transform.PackageScope void step(final GDGameLayer layer, final GDInstructionState state, final long delta) throws Exception {
        if (!this.running) {
            return;
        }
        this.@elapsed += delta;
        if (this.duration > 0 && this.elapsed >= this.duration) {
            this.stop(layer, state);
            return;
        }
        final double phase = this.elapsed / Math.max(1.0d, 1000 * this.halfPeriod) % 2;
        final double t = phase <= 1 ? phase : 2 - phase;
        final double ease = t < 0.5d ? 4 * t * t * t : 1 - 4 * (1 - t) * (1 - t) * (1 - t);
        this.apply(layer, state, phase < 1, ease);
    }

    private void apply(final GDGameLayer layer, final GDInstructionState state, final boolean on, final double ease) throws Exception {
        switch (this.kind) {
            case 'Flash':
                layer.setVisible(on != this.original);
                break;
            case 'FlashColor':
                layer.@gdObject.@basicColor = on ? this.tint : this.color;
                layer.setBasicColor(layer.@gdObject.@basicColor);
                break;
            case 'FlashOpacity':
                layer.@gdObject.@opacity = ((float) (this.opacity + (this.target - this.opacity) * ease));
                layer.updateGDObject(0);
                break;
            case 'FlashEffect':
                state.effects(layer).put(this.effect, Boolean.toString(on != this.original));
                break;
        }
    }

}


