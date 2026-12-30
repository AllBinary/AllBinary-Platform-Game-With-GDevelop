// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Translate panel slider limits and steps to the native 0..100 thumb position. 
::GDPanelControls <- class(::JObject) {
    static jclassname = "GDPanelControls";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    values = null;
    pending = null;

    function initFields_GDPanelControls() {
        this.values = ::WeakHashMap().jinit_WeakHashMap_0();
        this.pending = ::WeakHashMap().jinit_WeakHashMap_0();
    }

    function jinit_GDPanelControls_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPanelControls();
        return this;
    }
    

    function update_6(state, sliders, min, max, step, initial) {
        for (local i = 0; (i < sliders.size_0()); i++) {
            local slider = sliders.get_1(i);
            if (!this.values.containsKey_1(slider)) {
                local range = ::GDPanelControls_Range().jinit_GDPanelControls_Range_3(min, max, step);
                this.values.put_2(slider, range);
                range.assign_2(slider, (this.pending.containsKey_1(slider) ? this.pending.remove_1(slider) : initial));
            }
            local range = this.values.get_1(slider);
            if (!state.enabled_2(slider, "PanelSpriteSlider")) {
                if ((slider.Value_0() != range.percent)) {
                    slider.setValue_1(range.percent);
                }
                continue;
            }
            if (state.pressing_1(slider)) {
                local x = state.pressingX_1(slider);
                local width = ::Math.max_2(1, ::jint(slider.getX2_0() - slider.getXP_0()));
                range.assign_2(slider, (min + ::jfdiv((((max - min)) * ((::jint(x - slider.getXP_0()))).tofloat()), ((width).tofloat()).tofloat())));
            } else if ((slider.Value_0() != range.percent)) {
                range.assign_2(slider, (min + ((((max - min)) * (slider.Value_0()).tofloat()) / 100.0)));
            }
        }
    }
    

    function set_2(layer, value) {
        if (this.values.containsKey_1(layer)) {
            this.values.get_1(layer).assign_2(layer, value);
        } else {
            this.pending.put_2(layer, value);
        }
    }
    

    function get_1(layer) {
        return (this.values.containsKey_1(layer) ? this.values.get_1(layer).value : layer.Value_0());
    }
    

    function reset_0() {
        this.values.clear_0();
        this.pending.clear_0();
    }
}

::GDPanelControls_Range <- class(::JObject) {
    static jclassname = "GDPanelControls_Range";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    min = 0.0;
    max = 0.0;
    step = 0.0;
    value = 0.0;
    percent = 0;

    function initFields_GDPanelControls_Range() {
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDPanelControls_Range_3(min, max, step) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GDPanelControls_Range();
            this.min = min;
            this.max = max;
            this.step = step;
            return this;
        }
        

        function assign_2(layer, input) {
            local normalized = ((this.step > 0.0) ? (this.min + (::Math.round_1((this.step != 0 ? ((input - this.min)) / this.step : ::jfdiv(((input - this.min)), this.step))) * this.step)) : input);
            this.value = ::Math.max_2(this.min, ::Math.min_2(this.max, normalized));
            this.percent = ((this.max > this.min) ? ::jint(::Math.round_1(::jfdiv((((this.value - this.min)) * 100.0), ((this.max - this.min))))) : 0);
            layer.setValue_1(this.percent);
        }
}


