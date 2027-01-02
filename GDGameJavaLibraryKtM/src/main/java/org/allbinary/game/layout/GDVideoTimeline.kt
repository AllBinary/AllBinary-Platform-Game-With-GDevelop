
/* Generated Code Do Not Modify */
package org.allbinary.game.layout


open class GDVideoTimeline : java.lang.Object {
    companion object {
        @JvmField val EMPTY: GDVideoTimeline = GDVideoTimeline(0, 1, 1.0, false, 0.0)

    }

    private var frames: Int = 0

    private var stripSize: Int = 0

    private var rate: Double = 0.0

    private var time: Double = 0.0

    private var playing: Boolean = false

    private var loop: Boolean = false

    private var muted: Boolean = false

    private var toggleHeld: Boolean = false

    private var playingAtToggle: Boolean = false

    private var volume: Double = 0.0

    constructor(frames: Int, stripSize: Int, rate: Double, loop: Boolean, volume: Double) : super() {
        if (frames < 0 || stripSize < 1 || !(rate > 0.0)) {
            throw IllegalArgumentException("Invalid video dimensions")
        }
        this.frames = frames
        this.stripSize = stripSize
        this.rate = rate
        this.loop = loop
        this.volume = Math.max(0.0, Math.min(100.0, volume))
    }

    open fun toggleRequested(down: Boolean): Boolean {
        val edge: Boolean = down && !this.toggleHeld && this.frames > 0
        if (edge) {
            this.playingAtToggle = this.playing
        }
        this.toggleHeld = down && this.frames > 0
        return edge
    }

    open fun play() {
        if (this.frames == 0) {
            return
        }
        if (this.time >= this.duration()) {
            this.time = 0.0
        }
        this.playing = true
    }

    open fun pause() {
        this.playing = false
    }

    open fun playing(): Boolean {
        return this.playing
    }

    open fun wasPlaying(): Boolean {
        return this.playingAtToggle
    }

    open fun looping(): Boolean {
        return this.loop
    }

    open fun muted(): Boolean {
        return this.muted
    }

    open fun loop(enabled: Boolean) {
        if (this.frames > 0) {
            this.loop = enabled
        }
    }

    open fun mute(enabled: Boolean) {
        if (this.frames > 0) {
            this.muted = enabled
        }
    }

    open fun volume(value: Double) {
        if (this.frames > 0) {
            this.volume = Math.max(0.0, Math.min(100.0, value))
        }
    }

    open fun volume(): Double {
        return this.volume
    }

    open fun duration(): Double {
        return this.frames.toDouble() / this.rate
    }

    open fun time(): Double {
        return this.time
    }

    open fun seek(seconds: Double) {
        if (this.frames > 0 && !java.lang.Double.isNaN(seconds)) {
            this.time = Math.max(0.0, Math.min(this.duration(), seconds))
        }
    }

    open fun advance(milliseconds: Long) {
        if (!this.playing || milliseconds <= 0L) {
            return
        }
        this.time += milliseconds.toDouble() * 0.001
        if (this.time >= this.duration()) {
            if (this.loop) {
                this.time %= this.duration()
            } else {
                this.time = this.duration()
                this.playing = false
            }
        }
    }

    private fun frame(): Int {
        return Math.max(0, Math.min(this.frames - 1, (this.time * this.rate).toInt()))
    }

    open fun strip(): Int {
        return this.frame() / this.stripSize
    }

    open fun offset(): Int {
        return this.frame() % this.stripSize
    }

}


