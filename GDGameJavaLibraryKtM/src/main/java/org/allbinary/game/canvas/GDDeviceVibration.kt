
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas


open class GDDeviceVibration : java.lang.Object {
    companion object {
        @JvmField var output: GDDeviceVibration.Output? = GDDeviceVibration.Output()

        private var platformInstalled: Boolean = false

        fun installPlatform(output: GDDeviceVibration.Output?) {
            GDDeviceVibration.output = output
            GDDeviceVibration.platformInstalled = true
        }

        fun installDisplay(output: GDDeviceVibration.Output?) {
            if (!GDDeviceVibration.platformInstalled) {
                GDDeviceVibration.output = output
            }
        }

        private val EMPTY: IntArray = IntArray(0)

    }

    constructor() : super()

    open class Output : java.lang.Object {
        constructor() : super()

        open fun vibrate(milliseconds: Int) {
        }

    }

    private var pattern: IntArray? = GDDeviceVibration.EMPTY

    private var index: Int = 0

    private var remaining: Int = 0

    private var pulseCount: Int = 0

    private var lastPulse: Int = 0

    open fun pulseCount(): Int {
        return this.pulseCount
    }

    open fun lastPulse(): Int {
        return this.lastPulse
    }

    open fun active(): Boolean {
        return this.index < this.pattern!!.size
    }

    open fun stop() {
        if (this.active()) {
            GDDeviceVibration.output!!.vibrate(0)
        }
        this.pattern = GDDeviceVibration.EMPTY
        this.index = 0
        this.remaining = 0
    }

    open fun start(duration: Int) {
        this.stop()
        if (duration > 0) {
            this.play(intArrayOf(duration))
        }
    }

    open fun startPattern(text: String?) {
        val parts: Array<String?> = (text!! as java.lang.String).split(",", -1)
        val values: IntArray = IntArray(parts.size)
        var i: Int = 0
        while (i < parts.size) {
            try {
                values[i] = Math.max(0, java.lang.Integer.parseInt((parts[i]!! as java.lang.String).trim()))
            } catch (invalid: NumberFormatException) {
                return
            }
            i++
        }
        this.stop()
        this.play(values)
    }

    private fun play(values: IntArray?) {
        this.pattern = values
        this.remaining = values!![0]
        this.advance(0L, true)
    }

    open fun advance(elapsed: Long) {
        if (elapsed > 0L) {
            this.advance(elapsed, false)
        }
    }

    private fun advance(elapsed: Long, starting: Boolean) {
        if (!this.active()) {
            return
        }
        val previous: Int = this.index
        var delta: Long = Math.max(0L, elapsed)
        while (this.active() && delta >= this.remaining.toLong()) {
            delta -= this.remaining.toLong()
            this.index++
            if (this.active()) {
                this.remaining = this.pattern!![this.index]
            }
        }
        if (!this.active()) {
            return
        }
        this.remaining -= delta.toInt()
        if (this.index and 1 == 0 && (previous != this.index || starting)) {
            this.pulseCount++
            this.lastPulse = this.pattern!![this.index]
            GDDeviceVibration.output!!.vibrate(this.remaining)
        }
    }

}


