// Generated Code Do Not Modify
// package org.allbinary.game.canvas
#allow-switch-statement

// One running flash per behavior and object, advanced in layer time. 
::GDFlash <- class(::JObject) {
    static jclassname = "GDFlash";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    kind = null;
    halfPeriod = 0.0;
    elapsed = 0;
    duration = 0;
    running = false;
    original = false;
    opacity = 0.0;
    target = 0.0;
    color = null;
    tint = null;
    effect = null;

    function initFields_GDFlash() {
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.effect = "";
    }
    

    function jinit_GDFlash_2(kind, period) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDFlash();
        this.kind = kind;
        this.halfPeriod = period;
        return this;
    }
    

    function running_0() {
        return this.running;
    }
    

    function period_0() {
        return this.halfPeriod;
    }
    

    function period_1(seconds) {
        this.halfPeriod = ::Math.max_2(0.001, seconds);
    }
    

    function start_6(layer, state, seconds, tint, target, effect) {
        if ((this.running && !::jcall(this.effect, "equals_1", effect))) {
            this.stop_2(layer, state);
        }
        if (!this.running) {
            this.color = layer.gdObject.basicColor;
            this.opacity = layer.gdObject.opacity;
            this.original = (::jcall(this.kind, "equals_1", "FlashEffect") ? ::Boolean.parseBoolean_1(state.effects_1(layer).getOrDefault_2(effect, "false")) : layer.isVisible_0());
            this.running = true;
            this.elapsed = 0;
        }
        this.tint = tint;
        this.effect = effect;
        this.target = ::Math.max_2(0, ::Math.min_2(255, target));
        this.duration = ((seconds > 0.0) ? (this.elapsed + ::Math.max_2(1, ::Math.round_1((seconds * 1000.0)))) : 0);
        this.step_3(layer, state, 0);
    }
    

    function stop_2(layer, state) {
        if (this.running) {
            this.running = false;
            this.apply_4(layer, state, false, 0);
        }
    }
    

    function step_3(layer, state, delta) {
        if (!this.running) {
            return;
        }
        this.elapsed = (this.elapsed + delta);
        if (((this.duration > 0) && (this.elapsed >= this.duration))) {
            this.stop_2(layer, state);
            return;
        }
        local phase = ((this.elapsed / ::Math.max_2(1.0, (1000.0 * this.halfPeriod))) % 2);
        local t = ((phase <= 1.0) ? phase : (2.0 - phase));
        local ease = ((t < 0.5) ? (((4.0 * t) * t) * t) : (1.0 - (((4.0 * ((1.0 - t))) * ((1.0 - t))) * ((1.0 - t)))));
        this.apply_4(layer, state, (phase < 1.0), ease);
    }
    

    function apply_4(layer, state, on, ease) {
        switch (this.kind) {
        case "Flash":
                layer.setVisible_1((on != this.original));
                break;
        case "FlashColor":
                layer.gdObject.basicColor = (on ? this.tint : this.color);
                layer.setBasicColor_1(layer.gdObject.basicColor);
                break;
        case "FlashOpacity":
                layer.gdObject.opacity = ::jtofloat(((this.opacity + (((this.target - this.opacity)) * ease))));
                layer.updateGDObject_1(0);
                break;
        case "FlashEffect":
                state.effects_1(layer).put_2(this.effect, ::Boolean.toString_1((on != this.original)));
                break;
        }
    }
}


