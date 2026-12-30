// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
::GDDeviceVibration <- class(::JObject) {
    static jclassname = "GDDeviceVibration";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDDeviceVibration"];
    pattern = null;
    index = 0;
    remaining = 0;
    pulseCount = 0;
    lastPulse = 0;

    function initFields_GDDeviceVibration() {
        this.pattern = ::GDDeviceVibration.staticGet_EMPTY();
        ;
        ;
        ;
        ;
    }

    function jinit_GDDeviceVibration_0() {
        if (::GDDeviceVibration.jclinitstate[0] != 3) ::jclinit(::GDDeviceVibration);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDDeviceVibration();
        return this;
    }
    function staticGet_output() {
        if (::GDDeviceVibration.jclinitstate[0] != 3) {
            ::jclinit(::GDDeviceVibration);
            if (!("GDDeviceVibration.output" in ::jstatic)) {
                ::jstatic["GDDeviceVibration.output"] <- null;
                ::jstatic["GDDeviceVibration.output"] <- ::GDDeviceVibration_Output().jinit_GDDeviceVibration_Output_0();
            }
        }
        return ::jstatic["GDDeviceVibration.output"];
    }
    function staticSet_output(value) {
        if (::GDDeviceVibration.jclinitstate[0] != 3) ::jclinit(::GDDeviceVibration);
        ::jstatic["GDDeviceVibration.output"] <- value;
        return value;
    };
    function staticGet_platformInstalled() {
        if (::GDDeviceVibration.jclinitstate[0] != 3) {
            ::jclinit(::GDDeviceVibration);
            if (!("GDDeviceVibration.platformInstalled" in ::jstatic)) {
                ::jstatic["GDDeviceVibration.platformInstalled"] <- false;
                ::jstatic["GDDeviceVibration.platformInstalled"] <- false;
            }
        }
        return ::jstatic["GDDeviceVibration.platformInstalled"];
    }
    function staticSet_platformInstalled(value) {
        if (::GDDeviceVibration.jclinitstate[0] != 3) ::jclinit(::GDDeviceVibration);
        ::jstatic["GDDeviceVibration.platformInstalled"] <- value;
        return value;
    };
    function staticGet_EMPTY() {
        if (::GDDeviceVibration.jclinitstate[0] != 3) {
            ::jclinit(::GDDeviceVibration);
            if (!("GDDeviceVibration.EMPTY" in ::jstatic)) {
                ::jstatic["GDDeviceVibration.EMPTY"] <- null;
                ::jstatic["GDDeviceVibration.EMPTY"] <- ::jnewarray(0, 0);
            }
        }
        return ::jstatic["GDDeviceVibration.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDDeviceVibration.jclinitstate[0] != 3) ::jclinit(::GDDeviceVibration);
        ::jstatic["GDDeviceVibration.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDDeviceVibration, ["output", "platformInstalled", "EMPTY"]);
    }
    

    function installPlatform_1(output) {
        if (::GDDeviceVibration.jclinitstate[0] != 3) ::jclinit(::GDDeviceVibration);
        ::GDDeviceVibration.staticSet_output(output);
        ::GDDeviceVibration.staticSet_platformInstalled(true);
    }
    

    function installDisplay_1(output) {
        if (::GDDeviceVibration.jclinitstate[0] != 3) ::jclinit(::GDDeviceVibration);
        if (!::GDDeviceVibration.staticGet_platformInstalled()) {
            ::GDDeviceVibration.staticSet_output(output);
        }
    }
    

    function pulseCount_0() {
        return this.pulseCount;
    }
    

    function lastPulse_0() {
        return this.lastPulse;
    }
    

    function active_0() {
        return (this.index < this.pattern.len());
    }
    

    function stop_0() {
        if (this.active_0()) {
            ::GDDeviceVibration.staticGet_output().vibrate_1(0);
        }
        this.pattern = ::GDDeviceVibration.staticGet_EMPTY();
        this.index = 0;
        this.remaining = 0;
    }
    

    function start_1(duration) {
        this.stop_0();
        if ((duration > 0)) {
            this.play_1([duration]);
        }
    }
    

    function startPattern_1(text) {
        local parts = ::jcall(text, "split_2", ",", ::jint(-1));
        local values = ::jnewarray(parts.len(), 0);
        for (local i = 0; (i < parts.len()); i++) {
            try {
                values[i] = ::Math.max_2(0, ::Integer.parseInt_1(::jcall(parts[i], "trim_0")));
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "NumberFormatException")) {
                    local invalid = jcaught0;
                return;
                } else {
                    throw jcaught0;
                }
            }
        }
        this.stop_0();
        this.play_1(values);
    }
    

    function play_1(values) {
        this.pattern = values;
        this.remaining = values[0];
        this.advance_2(0, true);
    }
    

    function advance_1(elapsed) {
        if ((elapsed > 0)) {
            this.advance_2(elapsed, false);
        }
    }
    

    function advance_2(elapsed, starting) {
        if (!this.active_0()) {
            return;
        }
        local previous = this.index;
        local delta = ::Math.max_2(0, elapsed);
        while ((this.active_0() && (delta >= this.remaining))) {
            delta = (delta - this.remaining);
            this.index += (this.index != 2147483647 ? 1 : -4294967295);
            if (this.active_0()) {
                this.remaining = this.pattern[this.index];
            }
        }
        if (!this.active_0()) {
            return;
        }
        this.remaining = ::jint(this.remaining - ::jint(delta));
        if (((((this.index & 1)) == 0) && (((previous != this.index) || starting)))) {
            this.pulseCount += (this.pulseCount != 2147483647 ? 1 : -4294967295);
            this.lastPulse = this.pattern[this.index];
            ::GDDeviceVibration.staticGet_output().vibrate_1(this.remaining);
        }
    }
}

::GDDeviceVibration_Output <- class(::JObject) {
    static jclassname = "GDDeviceVibration_Output";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";

    function initFields_GDDeviceVibration_Output() {
    }

    function jinit_GDDeviceVibration_Output_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDDeviceVibration_Output();
        return this;
    }
        

        function vibrate_1(milliseconds) {
        }
}


