/* Generated Code Do Not Modify */
package org.allbinary.game.canvas


/** PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. */
final class GDPlatformerTrajectory private() {
    import _root_.org.allbinary.game.canvas.GDPlatformerTrajectory.{*}

}

object GDPlatformerTrajectory {
    def jumpY(time : Double, sustain : Double, speed : Double, gravity : Double, maxFall : Double) : Double = {
        if (gravity <= 0) {
            return -speed * time
        }
        val fallTime : Double = Math.min(time, maxFall / gravity)
        val falling : Double = (((gravity * fallTime) * fallTime) / 2) + (maxFall * (time - fallTime))
        val held : Double = Math.min(time, sustain)
        val decay : Double = Math.min(time - held, speed / gravity)
        return (falling - (speed * (held + decay))) + (((gravity * decay) * decay) / 2)
    }

    def peakTime(sustain : Double, speed : Double, gravity : Double, maxFall : Double) : Double = {
        if (gravity <= 0) {
            return 0
        }
        if (speed <= Math.min(maxFall, gravity * sustain)) {
            return speed / gravity
        }
        val peak : Double = (sustain + (speed / gravity)) / 2
        if (peak <= (maxFall / gravity)) {
            return peak
        }
        return sustain + ((speed - maxFall) / gravity)
    }

    /** Invert the peak height in the held, free and terminal velocity phases. */
    def speedForHeight(height : Double, sustain : Double, gravity : Double, maxFall : Double) : Double = {
        if (gravity <= 0) {
            return 0
        }
        val energy : Double = (2 * Math.abs(height)) * gravity
        val heldSpeed : Double = Math.sqrt(energy)
        val change : Double = gravity * sustain
        if (heldSpeed <= Math.min(change, maxFall)) {
            return heldSpeed
        }
        val common : Double = Math.sqrt(2 * ((change * change) + energy))
        if (common <= (2 * maxFall)) {
            return common - change
        }
        return (maxFall - change) + Math.sqrt(Math.max(0, ((change * change) + energy) - (maxFall * maxFall)))
    }

    /** Invert each monotone half of the jump without choosing unstable quadratic roots near the peak. */
    def crossingTime(y : Double, descending : Boolean, sustain : Double, speed : Double, gravity : Double, maxFall : Double) : Double = {
        if ((gravity <= 0) || (maxFall <= 0)) {
            return 0
        }
        val peak : Double = GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall)
        if (y <= GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall)) {
            return peak
        }
        if (!descending && (y >= 0)) {
            return 0
        }
        var left : Double = (if (descending) peak else 0)
        var right : Double = (if (descending) Math.max(sustain + (speed / gravity), maxFall / gravity) else peak)
        if (descending) {
            val terminalY : Double = GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall)
            if (y >= terminalY) {
                return right + ((y - terminalY) / maxFall)
            }
        }

        {
            var i : Int = 0
            while (i < 48) {
                val middle : Double = (left + right) / 2
                if ((GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y) == descending) {
                    left = middle
                } else {
                    right = middle
                }
                i += 1
            }
        }
        return (left + right) / 2
    }

}


