// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Playback clock for an imported silent clip with equally sized strips of video frames. 
@global export class GDVideoTimeline extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDVideoTimeline";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDVideoTimeline.jclinitDone) return;
        const jsaved = JThrowable.take(); GDVideoTimeline.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDVideoTimeline.jclinitDone = true;
        GDVideoTimeline.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDVideoTimeline | null = null;
    static get EMPTY(): GDVideoTimeline | null {
        GDVideoTimeline.jclinit();
        return GDVideoTimeline.jv_EMPTY;
    }
    static set EMPTY(value: GDVideoTimeline | null) {
        GDVideoTimeline.jclinit();
        GDVideoTimeline.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDVideoTimeline.jv_EMPTY = new GDVideoTimeline().jinit_GDVideoTimeline_5(0, 1, 1, false, 0);
    }
    frames: i32 = 0;
    stripSize: i32 = 0;
    rate: f64 = 0.0;
    time_f: f64 = 0.0;
    playing_f: bool = false;
    loop_f: bool = false;
    muted_f: bool = false;
    toggleHeld: bool = false;
    playingAtToggle: bool = false;
    volume_f: f64 = 0.0;

    jfields_GDVideoTimeline(): void {
    
    
    
    this.time_f = 0.0;
    this.playing_f = false;
    
    this.muted_f = false;
    this.toggleHeld = false;
    this.playingAtToggle = false;
    
    }
    

    jinit_GDVideoTimeline_5(frames: i32, stripSize: i32, rate: f64, loop: bool, volume: f64): GDVideoTimeline {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDVideoTimeline();
        if (frames < 0 || stripSize < 1 || !(rate > 0.0)) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Invalid video dimensions")); return this; }
        } if (JThrowable.pending !== null) return this;
        this.frames = frames;
        this.stripSize = stripSize;
        this.rate = rate;
        this.loop_f = loop;
        { const jt = JMath.max(0, JMath.min(100, volume)); if (JThrowable.pending !== null) return this; this.volume_f = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    toggleRequested(down: bool): bool {
        if (JThrowable.pending !== null) return false;
        let edge: bool = down && !this.toggleHeld && this.frames > 0;
        if (edge) {
            this.playingAtToggle = this.playing_f;
        }
        this.toggleHeld = down && this.frames > 0;
        return edge;
    }
    

    play(): void {
        if (JThrowable.pending !== null) return;
        if (this.frames == 0) {
            return;
        }
        if (this.time_f >= this.duration()) { if (JThrowable.pending !== null) return;
            this.time_f = 0.0;
        } if (JThrowable.pending !== null) return;
        this.playing_f = true;
    }
    

    pause(): void {
        if (JThrowable.pending !== null) return;
        this.playing_f = false;
    }
    

    playing(): bool {
        return this.playing_f;
    }
    

    wasPlaying(): bool {
        return this.playingAtToggle;
    }
    

    looping(): bool {
        return this.loop_f;
    }
    

    muted(): bool {
        return this.muted_f;
    }
    

    loop(enabled: bool): void {
        if (JThrowable.pending !== null) return;
        if (this.frames > 0) {
            this.loop_f = enabled;
        }
    }
    

    mute(enabled: bool): void {
        if (JThrowable.pending !== null) return;
        if (this.frames > 0) {
            this.muted_f = enabled;
        }
    }
    

    volume_1(value: f64): void {
        if (JThrowable.pending !== null) return;
        if (this.frames > 0) {
            { const jt = JMath.max(0, JMath.min(100, value)); if (JThrowable.pending !== null) return; this.volume_f = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    volume_0(): f64 {
        return this.volume_f;
    }
    

    duration(): f64 {
        return (<f64>(this.frames)) / this.rate;
    }
    

    time(): f64 {
        return this.time_f;
    }
    

    seek(seconds: f64): void {
        if (JThrowable.pending !== null) return;
        if (this.frames > 0 && !JDouble.isNaN(seconds)) { if (JThrowable.pending !== null) return;
            { const jt = JMath.max(0, JMath.min(this.duration(), seconds)); if (JThrowable.pending !== null) return; this.time_f = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    advance(milliseconds: i64): void {
        if (JThrowable.pending !== null) return;
        if (!this.playing_f || milliseconds <= (<i64>0)) {
            return;
        }
        this.time_f += (<f64>(milliseconds)) * 0.001;
        if (this.time_f >= this.duration()) { if (JThrowable.pending !== null) return;
            if (this.loop_f) {
                this.time_f %= this.duration(); if (JThrowable.pending !== null) return;
            } else {
                { const jt = this.duration(); if (JThrowable.pending !== null) return; this.time_f = jt; }; if (JThrowable.pending !== null) return;
                this.playing_f = false;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    frame(): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.max(0, JMath.min(this.frames - 1, JMath.toInt((this.time_f * this.rate))));
    }
    

    strip(): i32 {
        if (JThrowable.pending !== null) return 0;
        return jidiv(<i32>(this.frame()), <i32>(this.stripSize));
    }
    

    offset(): i32 {
        if (JThrowable.pending !== null) return 0;
        return jirem(<i32>(this.frame()), <i32>(this.stripSize));
    }
}

