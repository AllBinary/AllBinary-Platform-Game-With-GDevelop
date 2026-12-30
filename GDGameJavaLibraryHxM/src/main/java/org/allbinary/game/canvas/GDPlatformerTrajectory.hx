// Generated Code Do Not Modify
package org.allbinary.game.canvas;


// PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
class GDPlatformerTrajectory {
    public function new() {
    }

    public static function jumpY(time : Float, sustain : Float, speed : Float, gravity : Float, maxFall : Float) : Float {
        if (gravity <= 0.0) {
            return -speed * time;
        }
        final fallTime : Float = jre.lang.JavaMath.dmin(time, maxFall / gravity);
        final falling : Float = gravity * fallTime * fallTime / 2.0 + maxFall * (time - fallTime);
        final held : Float = jre.lang.JavaMath.dmin(time, sustain);
        final decay : Float = jre.lang.JavaMath.dmin(time - held, speed / gravity);
        return falling - speed * (held + decay) + gravity * decay * decay / 2.0;
    }

    public static function peakTime(sustain : Float, speed : Float, gravity : Float, maxFall : Float) : Float {
        if (gravity <= 0.0) {
            return 0.0;
        }
        if (speed <= jre.lang.JavaMath.dmin(maxFall, gravity * sustain)) {
            return speed / gravity;
        }
        final peak : Float = (sustain + speed / gravity) / 2.0;
        if (peak <= maxFall / gravity) {
            return peak;
        }
        return sustain + (speed - maxFall) / gravity;
    }

    public static function speedForHeight(height : Float, sustain : Float, gravity : Float, maxFall : Float) : Float {
        if (gravity <= 0.0) {
            return 0.0;
        }
        final energy : Float = 2.0 * jre.lang.JavaMath.dabs(height) * gravity;
        final heldSpeed : Float = Math.sqrt(energy);
        final change : Float = gravity * sustain;
        if (heldSpeed <= jre.lang.JavaMath.dmin(change, maxFall)) {
            return heldSpeed;
        }
        final common : Float = Math.sqrt(2.0 * (change * change + energy));
        if (common <= 2.0 * maxFall) {
            return common - change;
        }
        return maxFall - change + Math.sqrt(jre.lang.JavaMath.dmax(0, change * change + energy - maxFall * maxFall));
    }

    public static function crossingTime(y : Float, descending : Bool, sustain : Float, speed : Float, gravity : Float, maxFall : Float) : Float {
        if (gravity <= 0.0 || maxFall <= 0.0) {
            return 0.0;
        }
        final peak : Float = jre.lang.JavaNumber.toFloat(GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall));
        if (y <= GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall)) {
            return peak;
        }
        if (!descending && y >= 0.0) {
            return 0.0;
        }
        var left : Float = (descending ? peak : 0);
        var right : Float = (descending ? jre.lang.JavaMath.dmax(sustain + speed / gravity, maxFall / gravity) : peak);
        if (descending) {
            final terminalY : Float = jre.lang.JavaNumber.toFloat(GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall));
            if (y >= terminalY) {
                return right + (y - terminalY) / maxFall;
            }
        }
        for (i in 0...48) {
            final middle : Float = (left + right) / 2.0;
            if ((GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y) == descending) {
                left = middle;
            } else {
                right = middle;
            }
        }
        return (left + right) / 2.0;
    }

}

