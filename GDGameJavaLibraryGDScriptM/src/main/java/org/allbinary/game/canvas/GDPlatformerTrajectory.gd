# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDPlatformerTrajectory
extends JObject

const jinterfaces_GDPlatformerTrajectory = " "
const jclassname_GDPlatformerTrajectory = "org.allbinary.game.canvas.GDPlatformerTrajectory"

func jfields_GDPlatformerTrajectory():
    return self

func jinit_GDPlatformerTrajectory_0():
    super.jinit_JObject_0()
    self.jfields_GDPlatformerTrajectory()
    pass
    return self

static func jumpY_5(time, sustain, speed, gravity, maxFall):
    if (gravity <= 0.0):
        return ((-speed) * time)
    var jcN65887 = (float(maxFall) / gravity)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var fallTime = Math.min_2(time, jcN65887)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var falling = ((float(((gravity * fallTime) * fallTime)) / 2.0) + (maxFall * ((time - fallTime))))
    var held = Math.min_2(time, sustain)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN66159 = (float(speed) / gravity)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var decay = Math.min_2((time - held), jcN66159)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return ((falling - (speed * ((held + decay)))) + (float(((gravity * decay) * decay)) / 2.0))

static func peakTime_4(sustain, speed, gravity, maxFall):
    if (gravity <= 0.0):
        return 0.0
    if ((speed <= Math.min_2(maxFall, (gravity * sustain)))) and not (jexc_pending[0] and JThrowable.pending != null):
        return (float(speed) / gravity)
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var peak = (float(((sustain + (float(speed) / gravity)))) / 2.0)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (peak <= (float(maxFall) / gravity)):
        return peak
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (sustain + (float(((speed - maxFall))) / gravity))

static func speedForHeight_4(height, sustain, gravity, maxFall):
    if (gravity <= 0.0):
        return 0.0
    var energy = ((2.0 * Math.abs_1(height)) * gravity)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var heldSpeed = Math.sqrt_1(energy)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var change = (gravity * sustain)
    if ((heldSpeed <= Math.min_2(change, maxFall))) and not (jexc_pending[0] and JThrowable.pending != null):
        return heldSpeed
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var common = Math.sqrt_1((2.0 * (((change * change) + energy))))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (common <= (2.0 * maxFall)):
        return (common - change)
    return ((maxFall - change) + Math.sqrt_1(Math.max_2(0, (((change * change) + energy) - (maxFall * maxFall)))))

static func crossingTime_6(y, descending, sustain, speed, gravity, maxFall):
    if ((gravity <= 0.0) or (maxFall <= 0.0)):
        return 0.0
    var peak = GDPlatformerTrajectory.peakTime_4(sustain, speed, gravity, maxFall)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((y <= GDPlatformerTrajectory.jumpY_5(peak, sustain, speed, gravity, maxFall))) and not (jexc_pending[0] and JThrowable.pending != null):
        return peak
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((not descending) and (y >= 0.0)):
        return 0.0
    var left = (peak if descending else float(0))
    var right = (Math.max_2((sustain + (float(speed) / gravity)), (float(maxFall) / gravity)) if descending else peak)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if descending:
        var terminalY = GDPlatformerTrajectory.jumpY_5(right, sustain, speed, gravity, maxFall)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if (y >= terminalY):
            return (right + (float(((y - terminalY))) / maxFall))
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if true:
        var i = 0
        while ((i < 48)):
            var middle = (float(((left + right))) / 2.0)
            if ((((GDPlatformerTrajectory.jumpY_5(middle, sustain, speed, gravity, maxFall) < y)) == descending)) and not (jexc_pending[0] and JThrowable.pending != null):
                left = middle
            elif jexc_pending[0] and JThrowable.pending != null: return 0.0
            else:
                right = middle
            if jexc_pending[0] and JThrowable.pending != null: return 0.0
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (float(((left + right))) / 2.0)

