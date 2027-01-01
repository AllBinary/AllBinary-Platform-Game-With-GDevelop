/* Generated Code Do Not Modify */
package org.allbinary.game.canvas


/** A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. */
final class GDDeviceVibration {
    import _root_.org.allbinary.game.canvas.GDDeviceVibration.{*}

    private var pattern : Array[Int] = GDDeviceVibration.EMPTY

    private var index : Int = scala.compiletime.uninitialized

    private var remaining : Int = scala.compiletime.uninitialized

    private var pulseCount_GDDeviceVibration : Int = scala.compiletime.uninitialized

    private var lastPulse_GDDeviceVibration : Int = scala.compiletime.uninitialized

    def pulseCount() : Int = {
        return this.pulseCount_GDDeviceVibration
    }

    def lastPulse() : Int = {
        return this.lastPulse_GDDeviceVibration
    }

    def active() : Boolean = {
        return this.index < this.pattern.length
    }

    def stop() : Unit = {
        if (this.active()) {
            GDDeviceVibration.output.vibrate(0)
        }
        this.pattern = GDDeviceVibration.EMPTY
        this.index = 0
        this.remaining = 0
    }

    def start(duration : Int) : Unit = {
        this.stop()
        if (duration > 0) {
            this.play(Array[Int](duration))
        }
    }

    def startPattern(text : String) : Unit = {
        val parts : Array[String] = text.split(",", -1)
        val values : Array[Int] = new Array[Int](parts.length)

        {
            var i : Int = 0
            while (i < parts.length) {
                try {
                    values(i) = Math.max(0, Integer.parseInt(parts(i).trim()))
                } catch {
                    case invalid : NumberFormatException => {
                        return
                    }
                }
                i += 1
            }
        }
        this.stop()
        this.play(values)
    }

    private def play(values : Array[Int]) : Unit = {
        this.pattern = values
        this.remaining = values(0)
        this.advance(0, true)
    }

    def advance(elapsed : Long) : Unit = {
        if (elapsed > 0) {
            this.advance(elapsed, false)
        }
    }

    private def advance(elapsed : Long, starting : Boolean) : Unit = {
        if (!this.active()) {
            return
        }
        val previous : Int = this.index
        var delta : Long = Math.max(0L, elapsed)

        {
            while (this.active() && (delta >= this.remaining)) {
                delta -= this.remaining
                this.index += 1
                if (this.active()) {
                    this.remaining = this.pattern(this.index)
                }
            }
        }
        if (!this.active()) {
            return
        }
        this.remaining -= delta.toInt
        if (((this.index & 1) == 0) && ((previous != this.index) || starting)) {
            this.pulseCount_GDDeviceVibration += 1
            this.lastPulse_GDDeviceVibration = this.pattern(this.index)
            GDDeviceVibration.output.vibrate(this.remaining)
        }
    }

}

object GDDeviceVibration {
    class Output {

        def vibrate(milliseconds : Int) : Unit = {
        }

    }

    var output : Output = new Output()

    private var platformInstalled : Boolean = false

    def installPlatform(output : Output) : Unit = {
        GDDeviceVibration.output = output
        GDDeviceVibration.platformInstalled = true
    }

    def installDisplay(output : Output) : Unit = {
        if (!GDDeviceVibration.platformInstalled) {
            GDDeviceVibration.output = output
        }
    }

    private val EMPTY : Array[Int] = new Array[Int](0)

}


