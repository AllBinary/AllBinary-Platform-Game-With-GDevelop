/* Generated Code Do Not Modify */
package org.allbinary.game.layout


/** Playback clock for an imported silent clip with equally sized strips of video frames. */
final class GDVideoTimeline(param_frames : Int, param_stripSize : Int, param_rate : Double, param_loop : Boolean, param_volume : Double) {
    import _root_.org.allbinary.game.layout.GDVideoTimeline.{EMPTY as _, *}
    def EMPTY : GDVideoTimeline = _root_.org.allbinary.game.layout.GDVideoTimeline.EMPTY

    private var frames : Int = scala.compiletime.uninitialized

    private var stripSize : Int = scala.compiletime.uninitialized

    private var rate : Double = scala.compiletime.uninitialized

    private var time_GDVideoTimeline : Double = scala.compiletime.uninitialized

    private var playing_GDVideoTimeline : Boolean = scala.compiletime.uninitialized

    private var loop_GDVideoTimeline : Boolean = scala.compiletime.uninitialized

    private var muted_GDVideoTimeline : Boolean = scala.compiletime.uninitialized

    private var toggleHeld : Boolean = scala.compiletime.uninitialized

    private var playingAtToggle : Boolean = scala.compiletime.uninitialized

    private var volume_GDVideoTimeline : Double = scala.compiletime.uninitialized

    //Constructor
    {
        val frames : Int = param_frames
        val stripSize : Int = param_stripSize
        val rate : Double = param_rate
        val loop : Boolean = param_loop
        val volume : Double = param_volume
        if (((frames < 0) || (stripSize < 1)) || !(rate > 0)) {
            throw new IllegalArgumentException("Invalid video dimensions")
        }
        this.frames = frames
        this.stripSize = stripSize
        this.rate = rate
        this.loop_GDVideoTimeline = loop
        this.volume_GDVideoTimeline = Math.max(0, Math.min(100, volume))
    }

    def toggleRequested(down : Boolean) : Boolean = {
        val edge : Boolean = (down && !this.toggleHeld) && (this.frames > 0)
        if (edge) {
            this.playingAtToggle = this.playing_GDVideoTimeline
        }
        this.toggleHeld = down && (this.frames > 0)
        return edge
    }

    def play() : Unit = {
        if (this.frames == 0) {
            return
        }
        if (this.time_GDVideoTimeline >= this.duration()) {
            this.time_GDVideoTimeline = 0
        }
        this.playing_GDVideoTimeline = true
    }

    def pause() : Unit = {
        this.playing_GDVideoTimeline = false
    }

    def playing() : Boolean = {
        return this.playing_GDVideoTimeline
    }

    def wasPlaying() : Boolean = {
        return this.playingAtToggle
    }

    def looping() : Boolean = {
        return this.loop_GDVideoTimeline
    }

    def muted() : Boolean = {
        return this.muted_GDVideoTimeline
    }

    def loop(enabled : Boolean) : Unit = {
        if (this.frames > 0) {
            this.loop_GDVideoTimeline = enabled
        }
    }

    def mute(enabled : Boolean) : Unit = {
        if (this.frames > 0) {
            this.muted_GDVideoTimeline = enabled
        }
    }

    def volume(value : Double) : Unit = {
        if (this.frames > 0) {
            this.volume_GDVideoTimeline = Math.max(0, Math.min(100, value))
        }
    }

    def volume() : Double = {
        return this.volume_GDVideoTimeline
    }

    def duration() : Double = {
        return this.frames / this.rate
    }

    def time() : Double = {
        return this.time_GDVideoTimeline
    }

    def seek(seconds : Double) : Unit = {
        if ((this.frames > 0) && !_root_.java.lang.Double.isNaN(seconds)) {
            this.time_GDVideoTimeline = Math.max(0, Math.min(this.duration(), seconds))
        }
    }

    def advance(milliseconds : Long) : Unit = {
        if (!this.playing_GDVideoTimeline || (milliseconds <= 0)) {
            return
        }
        this.time_GDVideoTimeline += milliseconds * 0.001
        if (this.time_GDVideoTimeline >= this.duration()) {
            if (this.loop_GDVideoTimeline) {
                this.time_GDVideoTimeline %= this.duration()
            } else {
                this.time_GDVideoTimeline = this.duration()
                this.playing_GDVideoTimeline = false
            }
        }
    }

    private def frame() : Int = {
        return Math.max(0, Math.min(this.frames - 1, (this.time_GDVideoTimeline * this.rate).toInt))
    }

    def strip() : Int = {
        return this.frame() / this.stripSize
    }

    def offset() : Int = {
        return this.frame() % this.stripSize
    }

}

object GDVideoTimeline {
    val EMPTY : GDVideoTimeline = new GDVideoTimeline(0, 1, 1, false, 0)

}


