// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

// PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
class GDPlatformerTrajectory is JObject {
  javaClassName { "org.allbinary.game.canvas.GDPlatformerTrajectory" }


  initZeroes_GDPlatformerTrajectory() {
  }
  initFields_GDPlatformerTrajectory() {
  }
    
    construct new() {
    initZeroes_GDPlatformerTrajectory()
        super()
        initFields_GDPlatformerTrajectory()
    }
    

    static jumpY(time, sustain, speed, gravity, maxFall) {
        if ((gravity <= 0)) {
            return (-speed * time)
        }
        var fallTime = JR.dmin(time, (maxFall / gravity))
        var falling = ((((gravity * fallTime) * fallTime) / 2) + (maxFall * ((time - fallTime))))
        var held = JR.dmin(time, sustain)
        var decay = JR.dmin((time - held), (speed / gravity))
        return ((falling - (speed * ((held + decay)))) + (((gravity * decay) * decay) / 2))
    }
    

    static peakTime(sustain, speed, gravity, maxFall) {
        if ((gravity <= 0)) {
            return 0
        }
        if ((speed <= JR.dmin(maxFall, (gravity * sustain)))) {
            return (speed / gravity)
        }
        var peak = (((sustain + (speed / gravity))) / 2)
        if ((peak <= (maxFall / gravity))) {
            return peak
        }
        return (sustain + (((speed - maxFall)) / gravity))
    }
    

    static speedForHeight(height, sustain, gravity, maxFall) {
        if ((gravity <= 0)) {
            return 0
        }
        var energy = ((2 * (height).abs) * gravity)
        var heldSpeed = (energy).sqrt
        var change = (gravity * sustain)
        if ((heldSpeed <= JR.dmin(change, maxFall))) {
            return heldSpeed
        }
        var common = ((2 * (((change * change) + energy)))).sqrt
        if ((common <= (2 * maxFall))) {
            return (common - change)
        }
        return ((maxFall - change) + (JR.dmax(0, (((change * change) + energy) - (maxFall * maxFall)))).sqrt)
    }
    

    static crossingTime(y, descending, sustain, speed, gravity, maxFall) {
        if (((gravity <= 0) || (maxFall <= 0))) {
            return 0
        }
        var peak = GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall)
        if ((y <= GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall))) {
            return peak
        }
        if ((!descending && (y >= 0))) {
            return 0
        }
        var left = (descending ? peak : 0)
        var right = (descending ? JR.dmax((sustain + (speed / gravity)), (maxFall / gravity)) : peak)
        if (descending) {
            var terminalY = GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall)
            if ((y >= terminalY)) {
                return (right + (((y - terminalY)) / maxFall))
            }
        }
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < 48))) break
            var middle = (((left + right)) / 2)
            if ((((GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y)) == descending)) {
                left = middle
            } else {
                right = middle
            }
            }
        }
        return (((left + right)) / 2)
    }
}


