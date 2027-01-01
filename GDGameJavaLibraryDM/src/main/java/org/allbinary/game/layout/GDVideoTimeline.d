// Generated Code Do Not Modify
module org_allbinary_game_layout_GDVideoTimeline;

import jall;

//Playback clock for an imported silent clip with equally sized strips of video frames.
final class GDVideoTimeline : JObjectBase
{
    private int frames; alias frames_jfield = frames;
    private int stripSize; alias stripSize_jfield = stripSize;
    private double rate = 0; alias rate_jfield = rate;
    private double time_jfield = 0;
    private bool playing_jfield;
    private bool loop_jfield;
    private bool muted_jfield;
    private bool toggleHeld; alias toggleHeld_jfield = toggleHeld;
    private bool playingAtToggle; alias playingAtToggle_jfield = playingAtToggle;
    private double volume_jfield = 0;
    private static __gshared GDVideoTimeline jcell_EMPTY;
    static ref GDVideoTimeline EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDVideoTimeline(0, 1, 1, false, 0);
}
    

    this(int frames, int stripSize, double rate, bool loop, double volume)
    {
        if (frames < 0 || stripSize < 1 || !(rate > 0.0)) {
            throw jthrowable(new JIllegalArgumentException("Invalid video dimensions"));
        }
        this.frames = frames;
        this.stripSize = stripSize;
        this.rate = rate;
        this.loop_jfield = loop;
        this.volume_jfield = Math.max(0, Math.min(100, volume));
    }
    

    bool toggleRequested(bool down)
    {
        bool edge = down && !this.toggleHeld && this.frames > 0;
        if (edge) {
            this.playingAtToggle = this.playing_jfield;
        }
        this.toggleHeld = down && this.frames > 0;
        return edge;
    }
    

    void play()
    {
        if (this.frames == 0) {
            return;
        }
        if (this.time_jfield >= this.duration()) {
            this.time_jfield = 0.0;
        }
        this.playing_jfield = true;
    }
    

    void pause()
    {
        this.playing_jfield = false;
    }
    

    bool playing()
    {
        return this.playing_jfield;
    }
    

    bool wasPlaying()
    {
        return this.playingAtToggle;
    }
    

    bool looping()
    {
        return this.loop_jfield;
    }
    

    bool muted()
    {
        return this.muted_jfield;
    }
    

    void loop(bool enabled)
    {
        if (this.frames > 0) {
            this.loop_jfield = enabled;
        }
    }
    

    void mute(bool enabled)
    {
        if (this.frames > 0) {
            this.muted_jfield = enabled;
        }
    }
    

    void volume(double value)
    {
        if (this.frames > 0) {
            this.volume_jfield = Math.max(0, Math.min(100, value));
        }
    }
    

    double volume()
    {
        return this.volume_jfield;
    }
    

    double duration()
    {
        return cast(double) (this.frames) / this.rate;
    }
    

    double time()
    {
        return this.time_jfield;
    }
    

    void seek(double seconds)
    {
        if (this.frames > 0 && !Double.isNaN(seconds)) {
            this.time_jfield = Math.max(0, Math.min(this.duration(), seconds));
        }
    }
    

    void advance(long milliseconds)
    {
        if (!this.playing_jfield || milliseconds <= 0L) {
            return;
        }
        this.time_jfield += cast(double) (milliseconds) * 0.001;
        if (this.time_jfield >= this.duration()) {
            if (this.loop_jfield) {
                jold(this.time_jfield).op!"%"(this.duration());
            } else {
                this.time_jfield = this.duration();
                this.playing_jfield = false;
            }
        }
    }
    

    private int frame()
    {
        return Math.max(0, Math.min(this.frames - 1, jdoubleToInt((this.time_jfield * this.rate))));
    }
    

    int strip()
    {
        return jdiv(this.frame(), this.stripSize);
    }
    

    int offset()
    {
        return jrem(this.frame(), this.stripSize);
    }
}

