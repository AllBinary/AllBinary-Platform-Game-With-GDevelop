/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;


/** PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. */
@groovy.transform.CompileStatic
public final class GDPlatformerTrajectory {
    private GDPlatformerTrajectory() {
    }

    public static double jumpY(final double time, final double sustain, final double speed, final double gravity, final double maxFall) {
        if (gravity <= 0) {
            return -speed * time;
        }
        final double fallTime = Math.min(time, maxFall / gravity);
        final double falling = gravity * fallTime * fallTime / 2 + maxFall * (time - fallTime);
        final double held = Math.min(time, sustain);
        final double decay = Math.min(time - held, speed / gravity);
        return falling - speed * (held + decay) + gravity * decay * decay / 2;
    }

    public static double peakTime(final double sustain, final double speed, final double gravity, final double maxFall) {
        if (gravity <= 0) {
            return 0;
        }
        if (speed <= Math.min(maxFall, gravity * sustain)) {
            return speed / gravity;
        }
        final double peak = (sustain + speed / gravity) / 2;
        if (peak <= maxFall / gravity) {
            return peak;
        }
        return sustain + (speed - maxFall) / gravity;
    }

    /** Invert the peak height in the held, free and terminal velocity phases. */
    public static double speedForHeight(final double height, final double sustain, final double gravity, final double maxFall) {
        if (gravity <= 0) {
            return 0;
        }
        final double energy = 2 * Math.abs(height) * gravity;
        final double heldSpeed = Math.sqrt(energy);
        final double change = gravity * sustain;
        if (heldSpeed <= Math.min(change, maxFall)) {
            return heldSpeed;
        }
        final double common = Math.sqrt(2 * (change * change + energy));
        if (common <= 2 * maxFall) {
            return common - change;
        }
        return maxFall - change + Math.sqrt(Math.max(0, change * change + energy - maxFall * maxFall));
    }

    /** Invert each monotone half of the jump without choosing unstable quadratic roots near the peak. */
    public static double crossingTime(final double y, final boolean descending, final double sustain, final double speed, final double gravity, final double maxFall) {
        if (gravity <= 0 || maxFall <= 0) {
            return 0;
        }
        final double peak = GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall);
        if (y <= GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall)) {
            return peak;
        }
        if (!descending && y >= 0) {
            return 0;
        }
        double left = descending ? peak : 0;
        double right = descending ? Math.max(sustain + speed / gravity, maxFall / gravity) : peak;
        if (descending) {
            final double terminalY = GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall);
            if (y >= terminalY) {
                return right + (y - terminalY) / maxFall;
            }
        }
        for (int i = 0; i < 48; i++) {
            final double middle = (left + right) / 2;
            if ((GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y) == descending) {
                left = middle;
            } else {
                right = middle;
            }
        }
        return (left + right) / 2;
    }

}


