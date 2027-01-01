// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// One running flash per behavior and object, advanced in layer time. 
class GDFlash {
    late String kind;
    double halfPeriod = 0.0;
    int elapsed = 0;
    int duration = 0;
    bool running_jfield = false;
    bool original = false;
    double opacity = 0.0;
    double target = 0.0;
    late BasicColor color;
    late BasicColor tint;
    late String effect;

    // Java field initializers run after the base constructor
    void initFieldsGDFlash() {
    
    
    this.elapsed = 0;
    this.duration = 0;
    this.running_jfield = false;
    this.original = false;
    this.opacity = 0.0;
    this.target = 0.0;
    
    
    this.effect = "";
    }
    

    GDFlash(String kind, double period) {
        this.initFieldsGDFlash();
        this.kind = kind;
        this.halfPeriod = period;
    }
    

    bool running() {
        return this.running_jfield;
    }
    

    dynamic period([dynamic p0 = jnone]) {
        if (identical(p0, jnone)) {
            return this.period$0();
        }
        if (!identical(p0, jnone) && p0 is double) {
            return this.period$1(p0);
        }
        throw JException('NoSuchMethodError', 'period');
    }

    double period$0() {
        return this.halfPeriod;
    }
    

    void period$1(double seconds) {
        this.halfPeriod = JMath.maxDouble(0.001, seconds);
    }
    

    void start(dynamic layer, GDInstructionState state, double seconds, BasicColor tint, double target, String effect) {
        if (this.running_jfield && !(this.effect == effect)) {
            this.stop(layer, state);
        }
        if (!this.running_jfield) {
            this.color = layer.gdObject.basicColor;
            this.opacity = layer.gdObject.opacity;
            this.original = ((this.kind == "FlashEffect") ? Boolean.parseBoolean(state.effects(layer).getOrDefault(effect, "false")) : layer.isVisible());
            this.running_jfield = true;
            this.elapsed = 0;
        }
        this.tint = tint;
        this.effect = effect;
        this.target = JMath.maxDouble(0.0, JMath.minDouble(255.0, target));
        this.duration = (seconds > 0.0 ? this.elapsed + (JMath.maxInt(1, JMath.round(seconds * 1000.0)) as int) : 0);
        this.step(layer, state, 0);
    }
    

    void stop(dynamic layer, GDInstructionState state) {
        if (this.running_jfield) {
            this.running_jfield = false;
            this.apply(layer, state, false, 0.0);
        }
    }
    

    void step(dynamic layer, GDInstructionState state, int delta) {
        if (!this.running_jfield) {
            return;
        }
        this.elapsed += delta;
        if (this.duration > 0 && this.elapsed >= this.duration) {
            this.stop(layer, state);
            return;
        }
        final double phase = ((this.elapsed).toDouble() / JMath.maxDouble(1.0, 1000.0 * this.halfPeriod)).remainder(2.0);
        final double t = (phase <= 1.0 ? phase : 2.0 - phase);
        final double ease = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        this.apply(layer, state, phase < 1.0, ease);
    }
    

    void apply(dynamic layer, GDInstructionState state, bool on, double ease) {
        switch (this.kind) {
            case "Flash":
                layer.setVisible(on != this.original);
                break;
            case "FlashColor":
                layer.gdObject.basicColor = (on ? this.tint : this.color);
                layer.setBasicColor(layer.gdObject.basicColor);
                break;
            case "FlashOpacity":
                layer.gdObject.opacity = jfloat((this.opacity + (this.target - this.opacity) * ease));
                layer.updateGDObject(0);
                break;
            case "FlashEffect":
                state.effects(layer).put(this.effect, jstr(on != this.original));
                break;
        }
    }
}

