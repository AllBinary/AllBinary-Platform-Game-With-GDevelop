// Generated Code Do Not Modify

using System;
using System.Linq;

namespace org.allbinary.game.canvas;

// PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
public class GDPlatformerTrajectory
{
    private GDPlatformerTrajectory()
    {
    }

    public static double jumpY(double time, double sustain, double speed, double gravity, double maxFall)
    {
        if (gravity <= 0.0) {
            return -speed * time;
        }
        double fallTime = Math.Min(time, maxFall / gravity);
        double falling = gravity * fallTime * fallTime / 2.0 + maxFall * (time - fallTime);
        double held = Math.Min(time, sustain);
        double decay = Math.Min(time - held, speed / gravity);
        return falling - speed * (held + decay) + gravity * decay * decay / 2.0;
    }

    public static double peakTime(double sustain, double speed, double gravity, double maxFall)
    {
        if (gravity <= 0.0) {
            return 0.0;
        }
        if (speed <= Math.Min(maxFall, gravity * sustain)) {
            return speed / gravity;
        }
        double peak = (sustain + speed / gravity) / 2.0;
        if (peak <= maxFall / gravity) {
            return peak;
        }
        return sustain + (speed - maxFall) / gravity;
    }

    public static double speedForHeight(double height, double sustain, double gravity, double maxFall)
    {
        if (gravity <= 0.0) {
            return 0.0;
        }
        double energy = 2 * JavaOps.abs(height) * gravity;
        double heldSpeed = Math.Sqrt(energy);
        double change = gravity * sustain;
        if (heldSpeed <= Math.Min(change, maxFall)) {
            return heldSpeed;
        }
        double common = Math.Sqrt(2.0 * (change * change + energy));
        if (common <= 2.0 * maxFall) {
            return common - change;
        }
        return maxFall - change + Math.Sqrt(Math.Max(0, change * change + energy - maxFall * maxFall));
    }

    public static double crossingTime(double y, bool descending, double sustain, double speed, double gravity, double maxFall)
    {
        if (gravity <= 0.0 || maxFall <= 0.0) {
            return 0.0;
        }
        double peak = GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall);
        if (y <= GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall)) {
            return peak;
        }
        if (!descending && y >= 0.0) {
            return 0.0;
        }
        double left = (descending ? peak : 0);
        double right = (descending ? Math.Max(sustain + speed / gravity, maxFall / gravity) : peak);
        if (descending) {
            double terminalY = GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall);
            if (y >= terminalY) {
                return right + (y - terminalY) / maxFall;
            }
        }
        for (int i = 0; i < 48; i++) {
            double middle = (left + right) / 2.0;
            if ((GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y) == descending) {
                left = middle;
            } else {
                right = middle;
            }
        }
        return (left + right) / 2.0;
    }

}

