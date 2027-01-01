// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/WeakHashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// Translate panel slider limits and steps to the native 0..100 thumb position. 
class GDPanelControls {
    dynamic values;
    late WeakHashMap pending;

    // Java field initializers run after the base constructor
    void initFieldsGDPanelControls() {
    this.values = WeakHashMap();
    this.pending = WeakHashMap();
    }

    GDPanelControls() {
        this.initFieldsGDPanelControls();
    }
    

    void update(GDInstructionState state, BasicArrayList sliders, double min, double max, double step, double initial) {
        for (int i = 0; i < sliders.size(); i++) {
            final GDGameLayer slider = jJavaCast<GDGameLayer>(sliders.get(i));
            if (!this.values.containsKey(slider)) {
                final Range range = Range(min, max, step);
                this.values.put(slider, range);
                range.assign(slider, (this.pending.containsKey(slider) ? this.pending.remove(slider) : initial));
            }
            final Range range = this.values.get(slider);
            if (!state.enabled(slider, "PanelSpriteSlider")) {
                if (slider.Value() != range.percent) {
                    slider.setValue(range.percent);
                }
                continue;
            }
            if (state.pressing(slider)) {
                final int x = state.pressingX(slider);
                final int width = JMath.maxInt(1, jint(slider.getX2() - (slider.getXP() as int)));
                range.assign(slider, min + (max - min) * (jint((x - (slider.getXP() as int)))).toDouble() / (width).toDouble());
            } else if (slider.Value() != range.percent) {
                range.assign(slider, min + (max - min) * (slider.Value()).toDouble() / 100.0);
            }
        }
    }
    

    void set(dynamic layer, double value) {
        if (this.values.containsKey(layer)) {
            this.values.get(layer).assign(layer, value);
        } else {
            this.pending.put(layer, value);
        }
    }
    

    double get(dynamic layer) {
        return (this.values.containsKey(layer) ? this.values.get(layer).value : (layer.Value()).toDouble());
    }
    

    void reset() {
        this.values.clear();
        this.pending.clear();
    }
}

class Range {
    double min = 0.0;
    double max = 0.0;
    double step = 0.0;
    double value = 0.0;
    int percent = 0;

    // Java field initializers run after the base constructor
    void initFieldsRange() {
        
        
        
        this.value = 0.0;
        this.percent = 0;
    }
        

        Range(double min, double max, double step) {
            this.initFieldsRange();
            this.min = min;
            this.max = max;
            this.step = step;
        }
        

        void assign(dynamic layer, double input) {
            final double normalized = (this.step > 0.0 ? this.min + (JMath.round((input - this.min) / this.step)).toDouble() * this.step : input);
            this.value = JMath.maxDouble(this.min, JMath.minDouble(this.max, normalized));
            this.percent = (this.max > this.min ? jint(JMath.round((this.value - this.min) * 100.0 / (this.max - this.min))) : 0);
            layer.setValue(this.percent);
        }
}

