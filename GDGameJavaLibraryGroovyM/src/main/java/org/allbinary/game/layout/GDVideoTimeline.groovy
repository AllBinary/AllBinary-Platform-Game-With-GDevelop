/* Generated Code Do Not Modify */
package org.allbinary.game.layout;


/** Playback clock for an imported silent clip with equally sized strips of video frames. */
@groovy.transform.CompileStatic
public final class GDVideoTimeline {
    public static final GDVideoTimeline EMPTY = new GDVideoTimeline(0, 1, 1, false, 0);

    private final int frames;

    private final int stripSize;

    private final double rate;

    private double time;

    private boolean playing;

    private boolean loop;

    private boolean muted;

    private boolean toggleHeld;

    private boolean playingAtToggle;

    private double volume;

    public GDVideoTimeline(final int frames, final int stripSize, final double rate, final boolean loop, final double volume) {
        if (frames < 0 || stripSize < 1 || !(rate > 0)) {
            throw new IllegalArgumentException('Invalid video dimensions');
        }
        this.@frames = frames;
        this.@stripSize = stripSize;
        this.@rate = rate;
        this.@loop = loop;
        this.@volume = Math.max(0, Math.min(100, volume));
    }

    public boolean toggleRequested(final boolean down) {
        final boolean edge = down && !this.toggleHeld && this.frames > 0;
        if (edge) {
            this.@playingAtToggle = this.playing;
        }
        this.@toggleHeld = down && this.frames > 0;
        return edge;
    }

    public void play() {
        if (this.frames == 0) {
            return;
        }
        if (this.time >= this.duration()) {
            this.@time = 0;
        }
        this.@playing = true;
    }

    public void pause() {
        this.@playing = false;
    }

    public boolean playing() {
        return this.playing;
    }

    public boolean wasPlaying() {
        return this.playingAtToggle;
    }

    public boolean looping() {
        return this.loop;
    }

    public boolean muted() {
        return this.muted;
    }

    public void loop(final boolean enabled) {
        if (this.frames > 0) {
            this.@loop = enabled;
        }
    }

    public void mute(final boolean enabled) {
        if (this.frames > 0) {
            this.@muted = enabled;
        }
    }

    public void volume(final double value) {
        if (this.frames > 0) {
            this.@volume = Math.max(0, Math.min(100, value));
        }
    }

    public double volume() {
        return this.volume;
    }

    public double duration() {
        return this.frames / this.rate;
    }

    public double time() {
        return this.time;
    }

    public void seek(final double seconds) {
        if (this.frames > 0 && !Double.isNaN(seconds)) {
            this.@time = Math.max(0, Math.min(this.duration(), seconds));
        }
    }

    public void advance(final long milliseconds) {
        if (!this.playing || milliseconds <= 0) {
            return;
        }
        this.@time += milliseconds * 0.001d;
        if (this.time >= this.duration()) {
            if (this.loop) {
                this.@time %= this.duration();
            } else {
                this.@time = this.duration();
                this.@playing = false;
            }
        }
    }

    private int frame() {
        return Math.max(0, Math.min(this.frames - 1, ((int) (this.time * this.rate))));
    }

    public int strip() {
        return Math.divideExact(this.frame(), this.stripSize);
    }

    public int offset() {
        return this.frame() % this.stripSize;
    }

}


