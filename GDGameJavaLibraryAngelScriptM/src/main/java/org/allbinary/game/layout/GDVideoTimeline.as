// Generated Code Do Not Modify
// package org.allbinary.game.layout

// Playback clock for an imported silent clip with equally sized strips of video frames. 
class GDVideoTimeline : JObjectBase
{
    int frames_GDVideoTimeline;
    int stripSize_GDVideoTimeline;
    double rate_GDVideoTimeline;
    double time_GDVideoTimeline;
    bool playing_GDVideoTimeline;
    bool loop_GDVideoTimeline;
    bool muted_GDVideoTimeline;
    bool toggleHeld_GDVideoTimeline;
    bool playingAtToggle_GDVideoTimeline;
    double volume_GDVideoTimeline;
    

    GDVideoTimeline@ jinit_GDVideoTimeline(int frames, int stripSize, double rate, bool loop, double volume)
    {
        if (frames < 0 || stripSize < 1 || !(0.0 < rate)) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Invalid video dimensions"));
        }
        this.frames_GDVideoTimeline = frames;
        this.stripSize_GDVideoTimeline = stripSize;
        this.rate_GDVideoTimeline = rate;
        this.loop_GDVideoTimeline = loop;
        this.volume_GDVideoTimeline = Math::max(0, Math::min(100, volume));
        return this;
    }
    

    bool toggleRequested(bool down)
    {
        bool edge = down && !this.toggleHeld_GDVideoTimeline && this.frames_GDVideoTimeline > 0;
        if (edge) {
            this.playingAtToggle_GDVideoTimeline = this.playing_GDVideoTimeline;
        }
        this.toggleHeld_GDVideoTimeline = down && this.frames_GDVideoTimeline > 0;
        return edge;
    }
    

    void play()
    {
        if (this.frames_GDVideoTimeline == 0) {
            return;
        }
        if (this.duration() <= this.time_GDVideoTimeline) {
            this.time_GDVideoTimeline = 0.0;
        }
        this.playing_GDVideoTimeline = true;
    }
    

    void pause()
    {
        this.playing_GDVideoTimeline = false;
    }
    

    bool playing()
    {
        return this.playing_GDVideoTimeline;
    }
    

    bool wasPlaying()
    {
        return this.playingAtToggle_GDVideoTimeline;
    }
    

    bool looping()
    {
        return this.loop_GDVideoTimeline;
    }
    

    bool muted()
    {
        return this.muted_GDVideoTimeline;
    }
    

    void loop(bool enabled)
    {
        if (this.frames_GDVideoTimeline > 0) {
            this.loop_GDVideoTimeline = enabled;
        }
    }
    

    void mute(bool enabled)
    {
        if (this.frames_GDVideoTimeline > 0) {
            this.muted_GDVideoTimeline = enabled;
        }
    }
    

    void volume(double value)
    {
        if (this.frames_GDVideoTimeline > 0) {
            this.volume_GDVideoTimeline = Math::max(0, Math::min(100, value));
        }
    }
    

    double volume()
    {
        return this.volume_GDVideoTimeline;
    }
    

    double duration()
    {
        return (this.rate_GDVideoTimeline == 0 ? jdiv(this.rate_GDVideoTimeline, double(this.frames_GDVideoTimeline)) : double(this.frames_GDVideoTimeline) / this.rate_GDVideoTimeline);
    }
    

    double time()
    {
        return this.time_GDVideoTimeline;
    }
    

    void seek(double seconds)
    {
        if (this.frames_GDVideoTimeline > 0 && !Double::isNaN(seconds)) {
            this.time_GDVideoTimeline = Math::max(0, Math::min(this.duration(), seconds));
        }
    }
    

    void advance(int64 milliseconds)
    {
        if (!this.playing_GDVideoTimeline || milliseconds <= 0) {
            return;
        }
        this.time_GDVideoTimeline += double(milliseconds) * (4611686018427388.0 / 1125899906842624.0 / 4096.0);
        if (this.duration() <= this.time_GDVideoTimeline) {
            if (this.loop_GDVideoTimeline) {
                this.time_GDVideoTimeline = jrem(this.duration(), this.time_GDVideoTimeline);
            } else {
                this.time_GDVideoTimeline = this.duration();
                this.playing_GDVideoTimeline = false;
            }
        }
    }
    

    int frame()
    {
        return Math::max(0, Math::min(this.frames_GDVideoTimeline - 1, int(jdoubleToInt((this.time_GDVideoTimeline * this.rate_GDVideoTimeline)))));
    }
    

    int strip()
    {
        return (this.stripSize_GDVideoTimeline == -1 ? jdiv(this.stripSize_GDVideoTimeline, this.frame()) : this.frame() / this.stripSize_GDVideoTimeline);
    }
    

    int offset()
    {
        return (this.stripSize_GDVideoTimeline == -1 ? jrem(this.stripSize_GDVideoTimeline, this.frame()) : this.frame() % this.stripSize_GDVideoTimeline);
    }
}

namespace GDVideoTimeline
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDVideoTimeline().jinit_GDVideoTimeline(0, 1, 1, false, 0);
    }

    GDVideoTimeline@ jcell_EMPTY;
    GDVideoTimeline@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDVideoTimeline@ value) property { jclinit(); @jcell_EMPTY = value; }
}

