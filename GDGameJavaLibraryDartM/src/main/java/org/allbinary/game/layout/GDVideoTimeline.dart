// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layout

import 'package:allbinary/allbinary_java.dart';

// Playback clock for an imported silent clip with equally sized strips of video frames. 
class GDVideoTimeline {
    static final GDVideoTimeline EMPTY = GDVideoTimeline(0, 1, 1.0, false, 0.0);
    int frames = 0;
    int stripSize = 0;
    double rate = 0.0;
    double time_jfield = 0.0;
    bool playing_jfield = false;
    bool loop_jfield = false;
    bool muted_jfield = false;
    bool toggleHeld = false;
    bool playingAtToggle = false;
    double volume_jfield = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDVideoTimeline() {
    
    
    
    this.time_jfield = 0.0;
    this.playing_jfield = false;
    
    this.muted_jfield = false;
    this.toggleHeld = false;
    this.playingAtToggle = false;
    
    }
    

    GDVideoTimeline(int frames, int stripSize, double rate, bool loop, double volume) {
        this.initFieldsGDVideoTimeline();
        if (frames < 0 || stripSize < 1 || !(rate > 0.0)) {
            throw JException('IllegalArgumentException', "Invalid video dimensions");
        }
        this.frames = frames;
        this.stripSize = stripSize;
        this.rate = rate;
        this.loop_jfield = loop;
        this.volume_jfield = JMath.maxDouble(0.0, JMath.minDouble(100.0, volume));
    }
    

    bool toggleRequested(bool down) {
        final bool edge = down && !this.toggleHeld && this.frames > 0;
        if (edge) {
            this.playingAtToggle = this.playing_jfield;
        }
        this.toggleHeld = down && this.frames > 0;
        return edge;
    }
    

    void play() {
        if (this.frames == 0) {
            return;
        }
        if (this.time_jfield >= this.duration()) {
            this.time_jfield = 0.0;
        }
        this.playing_jfield = true;
    }
    

    void pause() {
        this.playing_jfield = false;
    }
    

    bool playing() {
        return this.playing_jfield;
    }
    

    bool wasPlaying() {
        return this.playingAtToggle;
    }
    

    bool looping() {
        return this.loop_jfield;
    }
    

    bool muted() {
        return this.muted_jfield;
    }
    

    void loop(bool enabled) {
        if (this.frames > 0) {
            this.loop_jfield = enabled;
        }
    }
    

    void mute(bool enabled) {
        if (this.frames > 0) {
            this.muted_jfield = enabled;
        }
    }
    

    dynamic volume([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && p0 is double) {
            return this.volume$1(p0);
        }
        if (identical(p0, jnone)) {
            return this.volume$0();
        }
        throw JException('NoSuchMethodError', 'volume');
    }

    void volume$1(double value) {
        if (this.frames > 0) {
            this.volume_jfield = JMath.maxDouble(0.0, JMath.minDouble(100.0, value));
        }
    }
    

    double volume$0() {
        return this.volume_jfield;
    }
    

    double duration() {
        return (this.frames).toDouble() / this.rate;
    }
    

    double time() {
        return this.time_jfield;
    }
    

    void seek(double seconds) {
        if (this.frames > 0 && !Double.isNaN(seconds)) {
            this.time_jfield = JMath.maxDouble(0.0, JMath.minDouble(this.duration(), seconds));
        }
    }
    

    void advance(int milliseconds) {
        if (!this.playing_jfield || milliseconds <= 0) {
            return;
        }
        this.time_jfield += (milliseconds).toDouble() * 0.001;
        if (this.time_jfield >= this.duration()) {
            if (this.loop_jfield) {
                this.time_jfield = (this.time_jfield).remainder(this.duration());
            } else {
                this.time_jfield = this.duration();
                this.playing_jfield = false;
            }
        }
    }
    

    int frame() {
        return JMath.maxInt(0, JMath.minInt(jint(this.frames - 1), JMath.toInt32((this.time_jfield * this.rate))));
    }
    

    int strip() {
        return jint(this.frame() ~/ this.stripSize);
    }
    

    int offset() {
        return (this.frame()).remainder(this.stripSize);
    }
}

