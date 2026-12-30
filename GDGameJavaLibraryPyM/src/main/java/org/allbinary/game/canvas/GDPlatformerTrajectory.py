# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin


# PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
class GDPlatformerTrajectory:
    

    def __init__(self) -> None:
        pass
    

    @staticmethod
    def jumpY(time: float, sustain: float, speed: float, gravity: float, maxFall: float) -> float:
        if gravity <= 0.0:
            return -speed * time
        fallTime: float = java_fmin(time, (maxFall / gravity if gravity else java_fdiv(maxFall, gravity)))
        falling: float = gravity * fallTime * fallTime / 2.0 + maxFall * (time - fallTime)
        held: float = java_fmin(time, sustain)
        decay: float = java_fmin(time - held, (speed / gravity if gravity else java_fdiv(speed, gravity)))
        return falling - speed * (held + decay) + gravity * decay * decay / 2.0
    

    @staticmethod
    def peakTime(sustain: float, speed: float, gravity: float, maxFall: float) -> float:
        if gravity <= 0.0:
            return 0.0
        if speed <= java_fmin(maxFall, gravity * sustain):
            return (speed / gravity if gravity else java_fdiv(speed, gravity))
        peak: float = (sustain + (speed / gravity if gravity else java_fdiv(speed, gravity))) / 2.0
        if peak <= (maxFall / gravity if gravity else java_fdiv(maxFall, gravity)):
            return peak
        return sustain + ((speed - maxFall) / gravity if gravity else java_fdiv((speed - maxFall), gravity))
    

    @staticmethod
    def speedForHeight(height: float, sustain: float, gravity: float, maxFall: float) -> float:
        if gravity <= 0.0:
            return 0.0
        energy: float = 2.0 * abs(height) * gravity
        heldSpeed: float = math.sqrt(energy)
        change: float = gravity * sustain
        if heldSpeed <= java_fmin(change, maxFall):
            return heldSpeed
        common: float = math.sqrt(2.0 * (change * change + energy))
        if common <= 2.0 * maxFall:
            return common - change
        return maxFall - change + math.sqrt(java_fmax(0, change * change + energy - maxFall * maxFall))
    

    @staticmethod
    def crossingTime(y: float, descending: bool, sustain: float, speed: float, gravity: float, maxFall: float) -> float:
        if gravity <= 0.0 or maxFall <= 0.0:
            return 0.0
        peak: float = GDPlatformerTrajectory.peakTime(sustain, speed, gravity, maxFall)
        if y <= GDPlatformerTrajectory.jumpY(peak, sustain, speed, gravity, maxFall):
            return peak
        if not (descending) and y >= 0.0:
            return 0.0
        left: float = (peak if descending else 0)
        right: float = (java_fmax(sustain + (speed / gravity if gravity else java_fdiv(speed, gravity)), (maxFall / gravity if gravity else java_fdiv(maxFall, gravity))) if descending else peak)
        if descending:
            terminalY: float = GDPlatformerTrajectory.jumpY(right, sustain, speed, gravity, maxFall)
            if y >= terminalY:
                return right + ((y - terminalY) / maxFall if maxFall else java_fdiv((y - terminalY), maxFall))
        for i in range(0, 48):
            middle: float = (left + right) / 2.0
            if (GDPlatformerTrajectory.jumpY(middle, sustain, speed, gravity, maxFall) < y) == descending:
                left = middle
            else:
                right = middle
        return (left + right) / 2.0


