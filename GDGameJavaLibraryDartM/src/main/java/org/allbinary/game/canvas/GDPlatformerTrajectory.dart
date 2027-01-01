// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';

// PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
class GDPlatformerTrajectory {
    

    GDPlatformerTrajectory() {
    }
    

    static double jumpY(double time, double sustain, double speed, double gravity, double maxFall) {
        if (gravity <= 0.0) {
            return -speed * time;
        }
        final double fallTime = JMath.minDouble(time, maxFall / gravity);
        final double falling = gravity * fallTime * fallTime / 2.0 + maxFall * (time - fallTime);
        final double held = JMath.minDouble(time, sustain);
        final double decay = JMath.minDouble(time - held, speed / gravity);
        return falling - speed * (held + decay) + gravity * decay * decay / 2.0;
    }
    

    static double peakTime(double sustain, double speed, double gravity, double maxFall) {
        if (gravity <= 0.0) {
            return 0.0;
        }
        if (speed <= JMath.minDouble(maxFall, gravity * sustain)) {
            return speed / gravity;
        }
        final double peak = (sustain + speed / gravity) / 2.0;
        if (peak <= maxFall / gravity) {
            return peak;
        }
        return sustain + (speed - maxFall) / gravity;
    }
    

    static double speedForHeight(double height, double sustain, double gravity, double maxFall) {
        if (gravity <= 0.0) {
            return 0.0;
        }
        final double energy = 2.0 * (height).abs() * gravity;
        final double heldSpeed = JMath.sqrt(energy);
        final double change = gravity * sustain;
        if (heldSpeed <= JMath.minDouble(change, maxFall)) {
            return heldSpeed;
        }
        final double common = JMath.sqrt(2.0 * (change * change + energy));
        if (common <= 2.0 * maxFall) {
            return common - change;
        }
        return maxFall - change + JMath.sqrt(JMath.maxDouble(0.0, change * change + energy - maxFall * maxFall));
    }
    

    static double crossingTime(double y, bool descending, double sustain, double speed, double gravity, double maxFall) {
        if (gravity <= 0.0 || maxFall <= 0.0) {
            return 0.0;
        }
        final double peak = GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall);
        if (y <= GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall)) {
            return peak;
        }
        if (!descending && y >= 0.0) {
            return 0.0;
        }
        double left = (descending ? peak : 0.0);
        double right = (descending ? JMath.maxDouble(sustain + speed / gravity, maxFall / gravity) : peak);
        if (descending) {
            final double terminalY = GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall);
            if (y >= terminalY) {
                return right + (y - terminalY) / maxFall;
            }
        }
        for (int i = 0; i < 48; i++) {
            final double middle = (left + right) / 2.0;
            if ((GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y) == descending) {
                left = middle;
            } else {
                right = middle;
            }
        }
        return (left + right) / 2.0;
    }
}

