// Generated Code Do Not Modify
package org.allbinary.game.canvas;


// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.canvas) class GDDeviceVibration {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_output = new GDDeviceVibration_Output();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_output : GDDeviceVibration_Output;
    private static function get_output() : GDDeviceVibration_Output { ensureJavaStaticFields(); return jvalue_output; }
    private static function set_output(v : GDDeviceVibration_Output) : GDDeviceVibration_Output { ensureJavaStaticFields(); return jvalue_output = v; }
    public static var output(get, set) : GDDeviceVibration_Output
    #else
    public static var output : GDDeviceVibration_Output = new GDDeviceVibration_Output()
    #end
    ;
    private static var platformInstalled : Bool = false;
    public static function installPlatform(output : GDDeviceVibration_Output) : Void {
        GDDeviceVibration.output = output;
        GDDeviceVibration.platformInstalled = true;
    }

    public static function installDisplay(output : GDDeviceVibration_Output) : Void {
        if (!GDDeviceVibration.platformInstalled) {
            GDDeviceVibration.output = output;
        }
    }

    private static final EMPTY : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var pattern : haxe.ds.Vector<Int> = GDDeviceVibration.EMPTY;
    private var index : Int = 0;
    private var remaining : Int = 0;
    private var pulseCountField : Int = 0;
    private var lastPulseField : Int = 0;
    public function pulseCount() : Int {
        return this.pulseCountField;
    }

    public function lastPulse() : Int {
        return this.lastPulseField;
    }

    public function active() : Bool {
        return this.index < this.pattern.length;
    }

    public function stop() : Void {
        if (this.active()) {
            GDDeviceVibration.output.vibrate(0);
        }
        this.pattern = GDDeviceVibration.EMPTY;
        this.index = 0;
        this.remaining = 0;
    }

    public function start(duration : Int) : Void {
        this.stop();
        if (duration > 0) {
            this.play(haxe.ds.Vector.fromArrayCopy(([duration] : Array<Int>)));
        }
    }

    public function startPattern(text : String) : Void {
        final parts : haxe.ds.Vector<String> = jre.lang.JavaString.split(text, ",", -1);
        final values : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...parts.length) 0]);
        for (i in 0...parts.length) {
            try {
                values[i] = jre.lang.JavaMath.max(0, jre.lang.Integer.parseInt(StringTools.trim(parts[i])));
            } catch (invalid : NumberFormatException) {
                return;
            }
        }
        this.stop();
        this.play(values);
    }

    private function play(values : haxe.ds.Vector<Int>) : Void {
        this.pattern = values;
        this.remaining = values[0];
        this.advance(0, true);
    }

    public function advance(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.advance_long(args[0]);
            return null;
        }
        if (args.length == 2) {
            this.advance_long_boolean(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: advance");
    }

    public function advance_long(elapsed : haxe.Int64) : Void {
        if (elapsed > 0) {
            this.advance_long_boolean(elapsed, false);
        }
    }

    private function advance_long_boolean(elapsed : haxe.Int64, starting : Bool) : Void {
        if (!this.active()) {
            return;
        }
        final previous : Int = this.index;
        var delta : haxe.Int64 = jre.lang.JavaMath.max(haxe.Int64.ofInt(0), elapsed);
        while (this.active() && delta >= haxe.Int64.ofInt(this.remaining)) {
            delta -= haxe.Int64.ofInt(this.remaining);
            this.index++;
            if (this.active()) {
                this.remaining = this.pattern[this.index];
            }
        }
        if (!this.active()) {
            return;
        }
        this.remaining -= (delta).low;
        if ((this.index & 1) == 0 && (previous != this.index || starting)) {
            this.pulseCountField++;
            this.lastPulseField = this.pattern[this.index];
            GDDeviceVibration.output.vibrate(this.remaining);
        }
    }

    public function new() {
    }
}

