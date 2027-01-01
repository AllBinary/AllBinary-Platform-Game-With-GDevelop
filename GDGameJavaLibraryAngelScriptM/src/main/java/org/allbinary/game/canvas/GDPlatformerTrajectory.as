// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
class GDPlatformerTrajectory : JObjectBase
{
    

    GDPlatformerTrajectory@ jinit_GDPlatformerTrajectory()
    {
        return this;
    }
}

namespace GDPlatformerTrajectory
{
    

    double jumpY(double time, double sustain, double speed, double gravity, double maxFall)
    {
        if (gravity <= 0.0) {
            return -speed * time;
        }
        double fallTime = Math::min(time, (gravity == 0 ? jdiv(gravity, maxFall) : maxFall / gravity));
        double falling = gravity * fallTime * fallTime / 2.0 + maxFall * (time - fallTime);
        double held = Math::min(time, sustain);
        double decay = Math::min(time - held, (gravity == 0 ? jdiv(gravity, speed) : speed / gravity));
        return falling - speed * (held + decay) + gravity * decay * decay / 2.0;
    }
    

    double peakTime(double sustain, double speed, double gravity, double maxFall)
    {
        if (gravity <= 0.0) {
            return 0.0;
        }
        if (speed <= Math::min(maxFall, gravity * sustain)) {
            return (gravity == 0 ? jdiv(gravity, speed) : speed / gravity);
        }
        double peak = (sustain + (gravity == 0 ? jdiv(gravity, speed) : speed / gravity)) / 2.0;
        if (peak <= (gravity == 0 ? jdiv(gravity, maxFall) : maxFall / gravity)) {
            return peak;
        }
        return sustain + (gravity == 0 ? jdiv(gravity, (speed - maxFall)) : (speed - maxFall) / gravity);
    }
    

    double speedForHeight(double height, double sustain, double gravity, double maxFall)
    {
        if (gravity <= 0.0) {
            return 0.0;
        }
        double energy = 2 * Math::abs(height) * gravity;
        double heldSpeed = Math::sqrt(energy);
        double change = gravity * sustain;
        if (heldSpeed <= Math::min(change, maxFall)) {
            return heldSpeed;
        }
        double common = Math::sqrt(2.0 * (change * change + energy));
        if (common <= 2.0 * maxFall) {
            return common - change;
        }
        return maxFall - change + Math::sqrt(Math::max(0, change * change + energy - maxFall * maxFall));
    }
    

    double crossingTime(double y, bool descending, double sustain, double speed, double gravity, double maxFall)
    {
        if (gravity <= 0.0 || maxFall <= 0.0) {
            return 0.0;
        }
        double peak = GDPlatformerTrajectory::peakTime(sustain, speed, gravity, maxFall);
        if (y <= GDPlatformerTrajectory::jumpY(peak, sustain, speed, gravity, maxFall)) {
            return peak;
        }
        if (!descending && 0.0 <= y) {
            return 0.0;
        }
        double left = (descending ? peak : 0);
        double right = (descending ? Math::max(sustain + (gravity == 0 ? jdiv(gravity, speed) : speed / gravity), (gravity == 0 ? jdiv(gravity, maxFall) : maxFall / gravity)) : peak);
        if (descending) {
            double terminalY = GDPlatformerTrajectory::jumpY(right, sustain, speed, gravity, maxFall);
            if (terminalY <= y) {
                return right + (maxFall == 0 ? jdiv(maxFall, (y - terminalY)) : (y - terminalY) / maxFall);
            }
        }
        for (int i = 0; i < 48; i++) {
            double middle = (left + right) / 2.0;
            if ((GDPlatformerTrajectory::jumpY(middle, sustain, speed, gravity, maxFall) < y) == descending) {
                left = middle;
            } else {
                right = middle;
            }
        }
        return (left + right) / 2.0;
    }
}

