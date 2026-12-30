// Generated Code Do Not Modify
package org.allbinary.game.layout;


// Playback clock for an imported silent clip with equally sized strips of video frames. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDVideoTimeline {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDVideoTimeline(0, 1, 1, false, 0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDVideoTimeline;
    private static function get_EMPTY() : GDVideoTimeline { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDVideoTimeline
    #else
    public static final EMPTY : GDVideoTimeline = new GDVideoTimeline(0, 1, 1, false, 0)
    #end
    ;
    private final frames : Int;
    private final stripSize : Int;
    private final rate : Float;
    private var timeField : Float = 0.0;
    private var playingField : Bool = false;
    private var loopField : Bool;
    private var mutedField : Bool = false;
    private var toggleHeld : Bool = false;
    private var playingAtToggle : Bool = false;
    private var volumeField : Float;
    public function new(frames : Int, stripSize : Int, rate : Float, loop : Bool, volume : Float) {
        if (frames < 0 || stripSize < 1 || !(rate > 0.0)) {
            throw new IllegalArgumentException("Invalid video dimensions");
        }
        this.frames = frames;
        this.stripSize = stripSize;
        this.rate = rate;
        this.loopField = loop;
        this.volumeField = jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(100, volume));
    }

    public function toggleRequested(down : Bool) : Bool {
        final edge : Bool = down && !this.toggleHeld && this.frames > 0;
        if (edge) {
            this.playingAtToggle = this.playingField;
        }
        this.toggleHeld = down && this.frames > 0;
        return edge;
    }

    public function play() : Void {
        if (this.frames == 0) {
            return;
        }
        if (this.timeField >= this.duration()) {
            this.timeField = 0.0;
        }
        this.playingField = true;
    }

    public function pause() : Void {
        this.playingField = false;
    }

    public function playing() : Bool {
        return this.playingField;
    }

    public function wasPlaying() : Bool {
        return this.playingAtToggle;
    }

    public function looping() : Bool {
        return this.loopField;
    }

    public function muted() : Bool {
        return this.mutedField;
    }

    public function loop(enabled : Bool) : Void {
        if (this.frames > 0) {
            this.loopField = enabled;
        }
    }

    public function mute(enabled : Bool) : Void {
        if (this.frames > 0) {
            this.mutedField = enabled;
        }
    }

    public function volume(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.volume_double(args[0]);
            return null;
        }
        if (args.length == 0) {
            return this.volume_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: volume");
    }

    public function volume_double(value : Float) : Void {
        if (this.frames > 0) {
            this.volumeField = jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(100, value));
        }
    }

    public function volume_() : Float {
        return this.volumeField;
    }

    public function duration() : Float {
        return this.frames / this.rate;
    }

    public function time() : Float {
        return this.timeField;
    }

    public function seek(seconds : Float) : Void {
        if (this.frames > 0 && !Math.isNaN(seconds)) {
            this.timeField = jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(this.duration(), seconds));
        }
    }

    public function advance(milliseconds : haxe.Int64) : Void {
        if (!this.playingField || milliseconds <= 0) {
            return;
        }
        this.timeField += jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(milliseconds)) *0.001;
        if (this.timeField >= this.duration()) {
            if (this.loopField) {
                this.timeField %= this.duration();
            } else {
                this.timeField = this.duration();
                this.playingField = false;
            }
        }
    }

    private function frame() : Int {
        return jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(this.frames - 1, jre.lang.JavaMath.d2i((this.timeField * this.rate))));
    }

    public function strip() : Int {
        return jre.lang.JavaMath.idiv(this.frame(), this.stripSize);
    }

    public function offset() : Int {
        return jre.lang.JavaMath.irem(this.frame(), this.stripSize);
    }

}

