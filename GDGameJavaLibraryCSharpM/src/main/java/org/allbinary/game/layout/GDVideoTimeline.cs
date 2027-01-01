// Generated Code Do Not Modify

using System;
using System.Linq;

namespace org.allbinary.game.layout;

// Playback clock for an imported silent clip with equally sized strips of video frames. 
public class GDVideoTimeline
{
    public static readonly GDVideoTimeline EMPTY = new GDVideoTimeline(0, 1, 1, false, 0);
    private readonly int frames;
    private readonly int stripSize;
    private readonly double rate;
    private double timeField = 0.0;
    private bool playingField = false;
    private bool loopField;
    private bool mutedField = false;
    private bool toggleHeld = false;
    private bool playingAtToggle = false;
    private double volumeField;
    public GDVideoTimeline(int frames, int stripSize, double rate, bool loop, double volume)
    {
        if (frames < 0 || stripSize < 1 || !(rate > 0.0)) {
            throw new ArgumentException("Invalid video dimensions");
        }
        this.frames = frames;
        this.stripSize = stripSize;
        this.rate = rate;
        this.loopField = loop;
        this.volumeField = Math.Max(0, Math.Min(100, volume));
    }

    public virtual bool toggleRequested(bool down)
    {
        bool edge = down && !this.toggleHeld && this.frames > 0;
        if (edge) {
            this.playingAtToggle = this.playingField;
        }
        this.toggleHeld = down && this.frames > 0;
        return edge;
    }

    public virtual void play()
    {
        if (this.frames == 0) {
            return;
        }
        if (this.timeField >= this.duration()) {
            this.timeField = 0.0;
        }
        this.playingField = true;
    }

    public virtual void pause()
    {
        this.playingField = false;
    }

    public virtual bool playing()
    {
        return this.playingField;
    }

    public virtual bool wasPlaying()
    {
        return this.playingAtToggle;
    }

    public virtual bool looping()
    {
        return this.loopField;
    }

    public virtual bool muted()
    {
        return this.mutedField;
    }

    public virtual void loop(bool enabled)
    {
        if (this.frames > 0) {
            this.loopField = enabled;
        }
    }

    public virtual void mute(bool enabled)
    {
        if (this.frames > 0) {
            this.mutedField = enabled;
        }
    }

    public virtual void volume(double value)
    {
        if (this.frames > 0) {
            this.volumeField = Math.Max(0, Math.Min(100, value));
        }
    }

    public virtual double volume()
    {
        return this.volumeField;
    }

    public virtual double duration()
    {
        return ((double) this.frames) / this.rate;
    }

    public virtual double time()
    {
        return this.timeField;
    }

    public virtual void seek(double seconds)
    {
        if (this.frames > 0 && !double.IsNaN(seconds)) {
            this.timeField = Math.Max(0, Math.Min(this.duration(), seconds));
        }
    }

    public virtual void advance(long milliseconds)
    {
        if (!this.playingField || milliseconds <= 0L) {
            return;
        }
        this.timeField += ((double) milliseconds) * 0.001;
        if (this.timeField >= this.duration()) {
            if (this.loopField) {
                this.timeField %= this.duration();
            } else {
                this.timeField = this.duration();
                this.playingField = false;
            }
        }
    }

    private int frame()
    {
        return Math.Max(0, Math.Min(this.frames - 1, ((int) (this.timeField * this.rate))));
    }

    public virtual int strip()
    {
        return JavaOps.div(this.frame(), this.stripSize);
    }

    public virtual int offset()
    {
        return JavaOps.rem(this.frame(), this.stripSize);
    }

}

