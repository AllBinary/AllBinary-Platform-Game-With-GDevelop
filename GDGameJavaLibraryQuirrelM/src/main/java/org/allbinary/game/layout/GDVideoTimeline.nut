// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Playback clock for an imported silent clip with equally sized strips of video frames. 
::GDVideoTimeline <- class(::JObject) {
    static jclassname = "GDVideoTimeline";
    static jpackage = "org.allbinary.game.layout";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDVideoTimeline"];
    frames = 0;
    stripSize = 0;
    rate = 0.0;
    time = 0.0;
    playing = false;
    loop = false;
    muted = false;
    toggleHeld = false;
    playingAtToggle = false;
    volume = 0.0;

    function initFields_GDVideoTimeline() {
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
    }
    function staticGet_EMPTY() {
        if (::GDVideoTimeline.jclinitstate[0] != 3) {
            ::jclinit(::GDVideoTimeline);
            if (!("GDVideoTimeline.EMPTY" in ::jstatic)) {
                ::jstatic["GDVideoTimeline.EMPTY"] <- null;
                ::jstatic["GDVideoTimeline.EMPTY"] <- ::GDVideoTimeline().jinit_GDVideoTimeline_5(0, 1, 1, false, 0);
            }
        }
        return ::jstatic["GDVideoTimeline.EMPTY"];
    }
    function staticSet_EMPTY(value) {
        if (::GDVideoTimeline.jclinitstate[0] != 3) ::jclinit(::GDVideoTimeline);
        ::jstatic["GDVideoTimeline.EMPTY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDVideoTimeline, ["EMPTY"]);
    }
    

    function jinit_GDVideoTimeline_5(frames, stripSize, rate, loop, volume) {
        if (::GDVideoTimeline.jclinitstate[0] != 3) ::jclinit(::GDVideoTimeline);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDVideoTimeline();
        if ((((frames < 0) || (stripSize < 1)) || !((rate > 0.0)))) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_1("Invalid video dimensions");
        }
        this.frames = frames;
        this.stripSize = stripSize;
        this.rate = rate;
        this.loop = loop;
        this.volume = ::Math.max_2(0, ::Math.min_2(100, volume));
        return this;
    }
    

    function toggleRequested_1(down) {
        local edge = ((down && !this.toggleHeld) && (this.frames > 0));
        if (edge) {
            this.playingAtToggle = this.playing;
        }
        this.toggleHeld = (down && (this.frames > 0));
        return edge;
    }
    

    function play_0() {
        if ((this.frames == 0)) {
            return;
        }
        if ((this.time >= this.duration_0())) {
            this.time = 0.0;
        }
        this.playing = true;
    }
    

    function pause_0() {
        this.playing = false;
    }
    

    function playing_0() {
        return this.playing;
    }
    

    function wasPlaying_0() {
        return this.playingAtToggle;
    }
    

    function looping_0() {
        return this.loop;
    }
    

    function muted_0() {
        return this.muted;
    }
    

    function loop_1(enabled) {
        if ((this.frames > 0)) {
            this.loop = enabled;
        }
    }
    

    function mute_1(enabled) {
        if ((this.frames > 0)) {
            this.muted = enabled;
        }
    }
    

    function volume_1(value) {
        if ((this.frames > 0)) {
            this.volume = ::Math.max_2(0, ::Math.min_2(100, value));
        }
    }
    

    function volume_0() {
        return this.volume;
    }
    

    function duration_0() {
        return (this.rate != 0 ? ((this.frames).tofloat()).tofloat() / this.rate : ::jfdiv(((this.frames).tofloat()).tofloat(), this.rate));
    }
    

    function time_0() {
        return this.time;
    }
    

    function seek_1(seconds) {
        if (((this.frames > 0) && !::Double.isNaN_1(seconds))) {
            this.time = ::Math.max_2(0, ::Math.min_2(this.duration_0(), seconds));
        }
    }
    

    function advance_1(milliseconds) {
        if ((!this.playing || (milliseconds <= 0))) {
            return;
        }
        this.time = (this.time + ((milliseconds).tofloat() * 0.001));
        if ((this.time >= this.duration_0())) {
            if (this.loop) {
                this.time = ::jfrem(this.time, this.duration_0());
            } else {
                this.time = this.duration_0();
                this.playing = false;
            }
        }
    }
    

    function frame_0() {
        return ::Math.max_2(0, ::Math.min_2(::jint(this.frames - 1), ::jd2i(((this.time * this.rate)))));
    }
    

    function strip_0() {
        return ::jint(this.frame_0() / this.stripSize);
    }
    

    function offset_0() {
        return (this.frame_0() % this.stripSize);
    }
}


