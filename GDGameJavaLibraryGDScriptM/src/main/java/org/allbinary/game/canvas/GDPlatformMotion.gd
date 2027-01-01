# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDPlatformMotion
extends JObject

const jinterfaces_GDPlatformMotion = " "
const jclassname_GDPlatformMotion = "org.allbinary.game.canvas.GDPlatformMotion"
var bodies_pGDPlatformMotion = null
var bounds_pGDPlatformMotion = null
var surfaces_pGDPlatformMotion = null
var ladders_pGDPlatformMotion = null
static var WHOLE_OBJECT = null
static func jget_WHOLE_OBJECT():
    jclinit_GDPlatformMotion()
    return WHOLE_OBJECT
static func jset_WHOLE_OBJECT(value):
    jclinit_GDPlatformMotion()
    WHOLE_OBJECT = value
    return value

static var jclinitstate_GDPlatformMotion = false
static func jclinit_GDPlatformMotion():
    if jclinitstate_GDPlatformMotion:
        return
    jclinitstate_GDPlatformMotion = true
    WHOLE_OBJECT = J.jnewarray(0, 0)

func jfields_GDPlatformMotion():
    self.bodies_pGDPlatformMotion = WeakHashMap.new().jinit_WeakHashMap_0()
    self.bounds_pGDPlatformMotion = IdentityHashMap.new().jinit_IdentityHashMap_0()
    self.surfaces_pGDPlatformMotion = ArrayList.new().jinit_ArrayList_0()
    self.ladders_pGDPlatformMotion = ArrayList.new().jinit_ArrayList_0()
    return self

func jinit_GDPlatformMotion_0():
    jclinit_GDPlatformMotion()
    super.jinit_JObject_0()
    self.jfields_GDPlatformMotion()
    return self

func body_1(layer):
    if ((not self.bodies_pGDPlatformMotion.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN122347 = Body_.new().jinit_Body__0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.bodies_pGDPlatformMotion.put_2(layer, jcN122347)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.bodies_pGDPlatformMotion.get_1(layer)

func reset_0():
    self.surfaces_pGDPlatformMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.ladders_pGDPlatformMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bodies_pGDPlatformMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bounds_pGDPlatformMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func beginFrame_0():
    self.surfaces_pGDPlatformMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.ladders_pGDPlatformMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func addLadders_1(platforms):
    self.ladders_pGDPlatformMotion.add_1(platforms)
    if jexc_pending[0] and JThrowable.pending != null: return

func addLadders_2(platforms, rectangles):
    addLadders_1(platforms)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bounds_pGDPlatformMotion.put_2(platforms, rectangles)
    if jexc_pending[0] and JThrowable.pending != null: return

func addJumpThroughTiles_2(platforms, rectangles):
    addSurfaces_2(platforms, rectangles)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < platforms.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN122928 = platforms.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            jumpThrough_2(jcN122928, true)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func onLadder_1(layer):
    return body_1(layer).climbing

func nearLadder_1(layer):
    var mid = (((int(layer.getXP_0() + J.jdiv(layer.gdObject.width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return false
    for list in J.jiterable(self.ladders_pGDPlatformMotion):
        if true:
            var i = 0
            var jfor1 = true
            while true:
                if jfor1:
                    jfor1 = false
                else:
                    i = J.jint(i + 1)
                if not (((i < list.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
                var ladder = list.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ladder.isDestroyed_0():
                    continue
                if jexc_pending[0] and JThrowable.pending != null: return false
                if self.bounds_pGDPlatformMotion.containsKey_1(list):
                    var rectangles = self.bounds_pGDPlatformMotion.get_1(list)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    if true:
                        var r = 0
                        while ((r < J.jlen(rectangles))):
                            var left = (((int(ladder.getXP_0() + rectangles[r]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            if jexc_pending[0] and JThrowable.pending != null: return false
                            var top = (((int(ladder.getYP_0() + rectangles[(((int(r + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            if jexc_pending[0] and JThrowable.pending != null: return false
                            if (((((mid >= left) and (mid < (((int(left + rectangles[(((int(r + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (layer.getY2_0() > top)) and (layer.getYP_0() < (((int(top + rectangles[(((int(r + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                                return true
                            elif jexc_pending[0] and JThrowable.pending != null: return false
                            if jexc_pending[0] and JThrowable.pending != null: return false
                            r = (((int(r + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if jexc_pending[0] and JThrowable.pending != null: return false
                    continue
                if jexc_pending[0] and JThrowable.pending != null: return false
                var jcN123991 = ladder.getXP_0()
                if jexc_pending[0] and JThrowable.pending != null: return false
                if (((((mid >= jcN123991) and (mid < ladder.getX2_0())) and (layer.getY2_0() > ladder.getYP_0())) and (layer.getYP_0() < ladder.getY2_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
                    return true
                elif jexc_pending[0] and JThrowable.pending != null: return false
                if jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func addSurfaces_1(platforms):
    self.surfaces_pGDPlatformMotion.add_1(platforms)
    if jexc_pending[0] and JThrowable.pending != null: return

func contains_3(target, x, y):
    for list in J.jiterable(self.bounds_pGDPlatformMotion.keySet_0()):
        if ((not list.contains_1(target))) and not (jexc_pending[0] and JThrowable.pending != null):
            continue
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        var rectangles = self.bounds_pGDPlatformMotion.get_1(list)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if true:
            var r = 0
            while ((r < J.jlen(rectangles))):
                var left = (((int(target.getXP_0() + rectangles[r]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: return false
                var top = (((int(target.getYP_0() + rectangles[(((int(r + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if jexc_pending[0] and JThrowable.pending != null: return false
                if ((((x >= left) and (x < (((int(left + rectangles[(((int(r + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) and (y >= top)) and (y < (((int(top + rectangles[(((int(r + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
                    return true
                r = (((int(r + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var jcN125035 = target.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((((x >= jcN125035) and (x < target.getX2_0())) and (y >= target.getYP_0())) and (y < target.getY2_0()))

func addSurfaces_2(platforms, rectangles):
    addSurfaces_1(platforms)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.bounds_pGDPlatformMotion.put_2(platforms, rectangles)
    if jexc_pending[0] and JThrowable.pending != null: return

func falling_1(layer):
    return (body_1(layer).vy > 0)

func grounded_1(layer):
    return body_1(layer).grounded

func markFootOrigin_1(layer):
    var jcN125557 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN125557.footOrigin = true
    if jexc_pending[0] and JThrowable.pending != null: return

func canJump_1(layer):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((not body.paused) and ((body.canJump or (body.remainingMillis > 0))))

func allowJump_1(layer):
    var jcN125834 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN125834.canJump = true
    if jexc_pending[0] and JThrowable.pending != null: return

func jumpSpeed_1(layer):
    return body_1(layer).jumpSpeed

func configureEvaluator_6(characters, gravity, maxFall, maxSpeed, sustain, height):
    if true:
        var index = 0
        var jfor4 = true
        while true:
            if jfor4:
                jfor4 = false
            else:
                index = J.jint(index + 1)
            if not (((index < characters.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var layer = characters.get_1(index)
            if jexc_pending[0] and JThrowable.pending != null: return
            var body = body_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            if body.evaluator:
                continue
            body.evaluator = true
            body.gravity = gravity
            body.maxFall = maxFall
            body.maxSpeed = maxSpeed
            setJumpSustain_2(layer, sustain)
            if jexc_pending[0] and JThrowable.pending != null: return
            jumpHeight_2(layer, height)
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func gravity_1(layer):
    return body_1(layer).gravity

func maxFall_1(layer):
    return body_1(layer).maxFall

func sustain_1(layer):
    return body_1(layer).sustainDuration

func gravity_2(layer, value):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.gravity = Math.max_2(0, value)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.customGravity = true

func maxFall_2(layer, value):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.maxFall = Math.max_2(0, value)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.customMaxFall = true

func sustain_2(layer, value):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.sustainDuration = Math.max_2(0, value)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.customSustain = true

func jumpHeight_2(layer, height):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN127525 = GDPlatformerTrajectory.speedForHeight_4(height, body.sustainDuration, body.gravity, body.maxFall)
    if jexc_pending[0] and JThrowable.pending != null: return
    jumpSpeed_2(layer, jcN127525)
    if jexc_pending[0] and JThrowable.pending != null: return

func drawJump_2(layer, painter):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var frequency = 30
    var samples = (((int(3 * frequency) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var x = J.jnewarray(samples, 0)
    var held = J.jnewarray(samples, 0)
    var released = J.jnewarray(samples, 0)
    var speed = maximumSpeed_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var index = 0
        while ((index < samples)):
            var time = (float(float(index)) / float(frequency))
            if jexc_pending[0] and JThrowable.pending != null: return
            x[index] = J.jd2i(Math.round_1((speed * time)))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN128226 = GDPlatformerTrajectory.jumpY_5(time, body.sustainDuration, body.jumpSpeed, body.gravity, body.maxFall)
            if jexc_pending[0] and JThrowable.pending != null: return
            held[index] = J.jd2i(Math.round_1(jcN128226))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN128373 = GDPlatformerTrajectory.jumpY_5(time, 0.0, body.jumpSpeed, body.gravity, body.maxFall)
            if jexc_pending[0] and JThrowable.pending != null: return
            released[index] = J.jd2i(Math.round_1(jcN128373))
            if jexc_pending[0] and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    painter.drawBand_3(x, held, released)
    if jexc_pending[0] and JThrowable.pending != null: return

func evaluateJump_4(layer, property, value, sustain):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var speed = body.jumpSpeed
    if J.s_equals_1(property, "JumpY"):
        return GDPlatformerTrajectory.jumpY_5(value, sustain, speed, body.gravity, body.maxFall)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN128865 = J.s_equals_1(property, "JumpPeakTime")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if ((jcN128865 or J.s_equals_1(property, "JumpPeakY"))) and not (jexc_pending[0] and JThrowable.pending != null):
        var peak = GDPlatformerTrajectory.peakTime_4(sustain, speed, body.gravity, body.maxFall)
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        var jcN129020 = J.s_equals_1(property, "JumpPeakTime")
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return (peak if jcN129020 else GDPlatformerTrajectory.jumpY_5(peak, sustain, speed, body.gravity, body.maxFall))
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN129159 = J.s_equals_1(property, "JumpDownTime")
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return GDPlatformerTrajectory.crossingTime_6(value, jcN129159, sustain, speed, body.gravity, body.maxFall)

func jumpSpeed_2(layer, value):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.jumpSpeed = Math.max_2(0, value)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.customJumpSpeed = true

func coyoteTime_2(layer, seconds):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if body.initialStep:
        body.canJump = false
    body.graceMillis = Math.max_2(0, Math.round_1((seconds * 1000.0)))
    if jexc_pending[0] and JThrowable.pending != null: return

func canCoyoteJump_1(layer):
    return (body_1(layer).remainingMillis > 0)

func jumping_1(layer):
    var jcN129917 = onLadder_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((not jcN129917) and (body_1(layer).vy < 0))

func hasBodies_0():
    return (not self.bodies_pGDPlatformMotion.isEmpty_0())

func usesLayerBounds_1(layer):
    var jcN130081 = self.bodies_pGDPlatformMotion.containsKey_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (jcN130081 and (body_1(layer).maxSpeed > 0))

func horizontalSpeed_1(layer):
    return body_1(layer).vx

func moving_1(layer):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return (((body.vx != 0.0) or (body.vy != 0.0)) or (body.move != 0))

func movingEvenALittle_1(layer):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return ((body.vx != 0.0) or (body.vy != 0.0))

func setMaximumSpeed_2(layer, value):
    var jcN130648 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN130648.speedLimit = Math.max_2(0, value)
    if jexc_pending[0] and JThrowable.pending != null: return

func maximumSpeed_1(layer):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (body.speedLimit if (body.speedLimit >= 0.0) else body.maxSpeed)

func ignoreControls_2(layer, ignore):
    var jcN130950 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN130950.ignoreControls = ignore
    if jexc_pending[0] and JThrowable.pending != null: return

func jumpThrough_2(layer, jumpThrough):
    var jcN131062 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN131062.jumpThrough = jumpThrough
    if jexc_pending[0] and JThrowable.pending != null: return

func active_2(layer, active):
    var jcN131174 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN131174.paused = (not active)
    if jexc_pending[0] and JThrowable.pending != null: return

func configureDive_4(layer, speed, gravity, limit):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.diveSpeed = speed
    body.diveGravity = gravity
    body.diveLimit = limit

func configureDash_7(layer, initial, acceleration, maximum, gravity, minimumTime, maximumTime):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.dashInitial = initial
    body.dashAcceleration = acceleration
    body.dashMax = maximum
    body.dashGravity = gravity
    body.minDuration = minimumTime
    body.maxDuration = maximumTime

func dash_1(layer):
    var jcN131984 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN131984.dashHeld = true
    if jexc_pending[0] and JThrowable.pending != null: return

func dive_1(layer):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((not body.paused) and (not body.grounded)) and (not body.diving)) and (body.vy != 0.0)):
        body.requestDive = true

func setJumpSustain_2(layer, seconds):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not body.customSustain):
        body.sustainDuration = Math.max_2(0, seconds)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func mapControls_6(layer, up, left, down, right, jump):
    var jcN132532 = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN132532.controls = [up, left, down, right, jump]
    if jexc_pending[0] and JThrowable.pending != null: return

func remappedControls_3(layer, state, defaults):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.jlen(body.controls_pBody_) == 0):
        if defaults:
            defaultControls_2(layer, state)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (body.ignoreControls or body.paused):
        return
    if state.held_1(body.controls_pBody_[0]):
        control_2(layer, "Up")
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if state.held_1(body.controls_pBody_[1]):
        control_2(layer, "Left")
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if state.held_1(body.controls_pBody_[2]):
        control_2(layer, "Down")
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if state.held_1(body.controls_pBody_[3]):
        control_2(layer, "Right")
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN133353 = state.held_1(body.controls_pBody_[4])
    if jexc_pending[0] and JThrowable.pending != null: return
    body.jumpHeld = jcN133353
    if jexc_pending[0] and JThrowable.pending != null: return
    if state.justPressed_1(body.controls_pBody_[4]):
        control_2(layer, "Jump")
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func defaultControls_2(layer, state):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (body.ignoreControls or body.paused):
        return
    if ((not self.ladders_pGDPlatformMotion.isEmpty_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        if state.held_1("Up"):
            control_2(layer, "Up")
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if state.held_1("Down"):
            control_2(layer, "Down")
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if state.held_1("Left"):
        control_2(layer, "Left")
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if state.held_1("Right"):
        control_2(layer, "Right")
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN134007 = state.held_1("Space")
    if jexc_pending[0] and JThrowable.pending != null: return
    body.jumpHeld = ((jcN134007 or state.held_1("Up")) or state.held_1("LShift"))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN134091 = state.justPressed_1("Space")
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((jcN134091 or state.justPressed_1("Up")) or state.justPressed_1("LShift"))) and not (jexc_pending[0] and JThrowable.pending != null):
        control_2(layer, "Jump")
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func touchControls_5(layer, state, mapper, sticks, buttons):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((body.paused or (not state.enabled_2(layer, mapper)))) and not (jexc_pending[0] and JThrowable.pending != null):
        body.touchJumpHeld = false
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        var jfor6 = true
        while true:
            if jfor6:
                jfor6 = false
            else:
                i = J.jint(i + 1)
            if not (((i < sticks.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var stick = sticks.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((state.joystick_2(stick, false) <= 0.2)) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var direction = state.joystick_2(stick, true)
            if jexc_pending[0] and JThrowable.pending != null: return
            var angle = Math.abs_1(direction)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (angle < 67.5):
                control_2(layer, "Right")
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if (angle > 112.5):
                control_2(layer, "Left")
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((((not self.ladders_pGDPlatformMotion.isEmpty_0()) and (angle > 22.5)) and (angle < 157.5))) and not (jexc_pending[0] and JThrowable.pending != null):
                control_2(layer, ("Up" if (direction < 0.0) else "Down"))
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            break
    if jexc_pending[0] and JThrowable.pending != null: return
    var pressed = state.pressingAny_1(buttons)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (pressed and (not body.touchJumpHeld)):
        control_2(layer, "Jump")
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    body.touchJumpHeld = pressed
    body.jumpHeld = (body.jumpHeld or pressed)

func control_2(layer, command):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equalsIgnoreCase_1("Jump", command):
        body.jump = true
        body.jumpHeld = true
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equalsIgnoreCase_1("Ladder", command):
        body.grabLadder = true
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equalsIgnoreCase_1("Up", command):
        body.climb = J.jint(-1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equalsIgnoreCase_1("Down", command):
        body.climb = 1
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equalsIgnoreCase_1("Right", command):
        body.move = J.jint(body.move + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equalsIgnoreCase_1("Left", command):
        body.move = J.jint(body.move - 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func step_8(layer, elapsed, gravity, maxFall, jump, maxSpeed, acceleration, deceleration):
    if (((elapsed <= 0) or layer.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not body.customJumpSpeed):
        body.jumpSpeed = jump
    if (not body.customGravity):
        body.gravity = gravity
    if (not body.customMaxFall):
        body.maxFall = maxFall
    if body.paused:
        return
    body.maxSpeed = maxSpeed
    var limit = maximumSpeed_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var seconds = (float(float(Math.min_2(elapsed, 100))) / 1000.0)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (body.remainingMillis > 0):
        body.remainingMillis = Math.max_2(0, (body.remainingMillis - elapsed))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN136529 = self.ladders_pGDPlatformMotion.isEmpty_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var ladder = ((((not jcN136529) and (((body.climbing or body.grabLadder) or (body.climb != 0))))) and nearLadder_1(layer))
    if jexc_pending[0] and JThrowable.pending != null: return
    body.climbing = (ladder and (((not body.jump) or (body.climb != 0))))
    body.grabLadder = false
    if body.climbing:
        body.jump = false
        body.canJump = true
        body.sustainLeft = 0.0
    var takingOff = (((body.canJump or (body.remainingMillis > 0))) and body.jump)
    if takingOff:
        body.remainingMillis = 0
        body.vy = (-body.jumpSpeed)
        if body.evaluator:
            body.flightTime = 0.0
            body.flightSpeed = body.jumpSpeed
            body.flightSustain = body.sustainDuration
        body.sustainLeft = body.sustainDuration
        body.canJump = false
    body.jump = false
    if ((not body.dashing) and (body.move != 0)):
        body.facing = (J.jint(-1) if (body.move < 0) else 1)
    if ((body.dashHeld and body.dashReady) and (body.maxDuration > 0.0)):
        body.dashReady = false
        body.dashing = true
        body.dashTime = 0.0
        body.vx = (float(body.facing) * body.dashInitial)
        body.vy = 0.0
        body.remainderY = 0.0
    if (body.dashing and (((body.requestDive or (body.dashTime >= body.maxDuration)) or (((not body.dashHeld) and (body.dashTime >= body.minDuration)))))):
        body.dashing = false
    if (((not body.dashHeld) and body.grounded) and (not body.dashing)):
        body.dashReady = true
    body.dashHeld = false
    if body.dashing:
        body.dashTime = (body.dashTime + seconds)
        body.vx = (float(body.facing) * Math.min_2(body.dashMax, (Math.abs_1(body.vx) + (body.dashAcceleration * seconds))))
        if jexc_pending[0] and JThrowable.pending != null: return
    elif (body.move != 0):
        body.vx = Math.max_2((-limit), Math.min_2(limit, (body.vx + ((Math.signum_1(body.move) * acceleration) * seconds))))
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        body.vx = (Math.signum_1(body.vx) * Math.max_2(0, (Math.abs_1(body.vx) - (deceleration * seconds))))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    body.move = 0
    if (body.requestDive and (body.diveLimit > 0.0)):
        body.diving = true
        body.remainingMillis = 0
        body.canJump = false
        body.vy = body.diveSpeed
        body.remainderY = 0.0
    body.requestDive = false
    if ((not body.jumpHeld) and body.evaluator):
        body.flightSustain = Math.min_2(body.flightTime, body.flightSustain)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((((not body.jumpHeld) or (body.vy >= 0.0)) or body.dashing) or body.diving):
        body.sustainLeft = 0.0
    body.jumpHeld = false
    var sustained = Math.min_2(seconds, body.sustainLeft)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.sustainLeft = (body.sustainLeft - sustained)
    body.remainderX = (body.remainderX + (body.vx * seconds))
    if ((((body.evaluator and (body.flightSpeed > 0.0)) and (not body.diving)) and (not body.dashing)) and (not body.climbing)):
        var before = GDPlatformerTrajectory.jumpY_5(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.flightTime = (body.flightTime + seconds)
        var after = GDPlatformerTrajectory.jumpY_5(body.flightTime, body.flightSustain, body.flightSpeed, body.gravity, body.maxFall)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN140251 = (float(((after - before))) / seconds)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.vy = jcN140251
        if jexc_pending[0] and JThrowable.pending != null: return
        body.remainderY = (body.remainderY + (after - before))
    else:
        body.flightSpeed = 0.0
        body.vy = (Math.min_2(body.diveLimit, (body.vy + (body.diveGravity * seconds))) if body.diving else Math.min_2(body.maxFall, (body.vy + (((body.dashGravity if body.dashing else body.gravity)) * ((seconds - sustained))))))
        if jexc_pending[0] and JThrowable.pending != null: return
        if body.climbing:
            body.vy = (float(body.climb) * limit)
        body.remainderY = (body.remainderY + (body.vy * seconds))
    if jexc_pending[0] and JThrowable.pending != null: return
    body.climb = 0
    var dx = J.jd2i(body.remainderX)
    var dy = J.jd2i(body.remainderY)
    body.remainderX = (body.remainderX - float(dx))
    body.remainderY = (body.remainderY - float(dy))
    var x = (((int(layer.getXP_0() + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var y = (((int(layer.getYP_0() + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN140676 = layer.getY2_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var height = (((int(jcN140676 - layer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var wasGrounded = body.grounded
    body.grounded = false
    for platforms in J.jiterable(self.surfaces_pGDPlatformMotion):
        var fixed = self.bounds_pGDPlatformMotion.getOrDefault_2(platforms, GDPlatformMotion.WHOLE_OBJECT)
        if jexc_pending[0] and JThrowable.pending != null: return
        if true:
            var i = 0
            var jfor7 = true
            while true:
                if jfor7:
                    jfor7 = false
                else:
                    i = J.jint(i + 1)
                if not (((i < platforms.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
                var platform = platforms.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return
                if ((J.jsame(platform, layer) or platform.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                var field = not J.jsame(platform.field, GDMarchingField.jget_EMPTY())
                var grid = not J.jsame(platform.grid, GDMutableGrid.jget_EMPTY())
                var rectangles = (platform.field.hitboxes_0() if field else (platform.grid.bounds if grid else fixed))
                if jexc_pending[0] and JThrowable.pending != null: return
                var whole = (J.jlen(rectangles) == 0)
                if (((field or grid)) and whole):
                    continue
                if true:
                    var r = 0
                    var jfor8 = true
                    while true:
                        if jfor8:
                            jfor8 = false
                        else:
                            r = (((int(r + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if not (((r < Math.max_2(4, J.jlen(rectangles)))) and not (jexc_pending[0] and JThrowable.pending != null)): break
                        var left = (((int(((0 if field else platform.getXP_0())) + ((0 if whole else rectangles[r]))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var right = (platform.getX2_0() if whole else (((int(left + rectangles[(((int(r + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        if (((x >= right) or ((((int(layer.getX2_0() + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= left))) and not (jexc_pending[0] and JThrowable.pending != null):
                            continue
                        elif jexc_pending[0] and JThrowable.pending != null: return
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var top = (((int(((0 if field else platform.getYP_0())) + ((0 if whole else rectangles[(((int(r + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var bottom = (platform.getY2_0() if whole else (((int(top + rectangles[(((int(r + 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var footAtTop = ((body.initialStep and body.footOrigin) and (layer.getYP_0() == top))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var startsOnFloor = (((((body.initialStep or grid)) and (not body_1(platform).jumpThrough)) and ((footAtTop or ((((int(layer.getYP_0() + J.jdiv(height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= top)))) and (layer.getY2_0() > top))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        if ((((body.vy >= 0.0) and (((layer.getY2_0() <= top) or startsOnFloor))) and ((((int(y + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= top))) and not (jexc_pending[0] and JThrowable.pending != null):
                            y = (((int(top - height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            body.flightSpeed = 0.0
                            body.grounded = true
                            body.diving = false
                            body.canJump = true
                            body.vy = 0.0
                            body.remainderY = 0.0
                        elif jexc_pending[0] and JThrowable.pending != null: return
                        elif (((((not body_1(platform).jumpThrough) and (body.vy < 0.0)) and (layer.getYP_0() >= bottom)) and (y <= bottom))) and not (jexc_pending[0] and JThrowable.pending != null):
                            y = bottom
                            body.flightSpeed = 0.0
                            body.vy = 0.0
                            body.remainderY = 0.0
                        elif jexc_pending[0] and JThrowable.pending != null: return
                        if jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if body.grounded:
        body.remainingMillis = 0
    elif ((wasGrounded and (not takingOff)) and (body.graceMillis >= 0)):
        body.canJump = false
        body.remainingMillis = body.graceMillis
    body.initialStep = false
    var jcN143277 = layer.getZP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.setPosition_3(x, y, jcN143277)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.updateGDObject_1(elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return
class Body_ extends JObject:
    const jinterfaces_Body_ = " "
    const jclassname_Body_ = "org.allbinary.game.canvas.Body"
    var controls_pBody_ = null
    var vx = 0.0
    var vy = 0.0
    var remainderX = 0.0
    var remainderY = 0.0
    var grounded = false
    var footOrigin = false
    var graceMillis = J.jint(-1)
    var remainingMillis = 0
    var initialStep = true
    var paused = false
    var canJump = true
    var jump = false
    var jumpHeld = false
    var touchJumpHeld = false
    var jumpSpeed = 0.0
    var customJumpSpeed = false
    var evaluator = false
    var customSustain = false
    var gravity = 1000.0
    var maxFall = 700.0
    var customGravity = false
    var customMaxFall = false
    var flightTime = 0.0
    var flightSpeed = 0.0
    var flightSustain = 0.0
    var sustainLeft = 0.0
    var sustainDuration = 0.0
    var diving = false
    var requestDive = false
    var dashHeld = false
    var dashing = false
    var dashReady = true
    var facing = 1
    var dashTime = 0.0
    var dashInitial = 0.0
    var dashAcceleration = 0.0
    var dashMax = 0.0
    var dashGravity = 0.0
    var minDuration = 0.0
    var maxDuration = 0.0
    var diveSpeed = 0.0
    var diveGravity = 0.0
    var diveLimit = 0.0
    var move = 0
    var speedLimit = float(J.jint(-1))
    var maxSpeed = 0.0
    var ignoreControls = false
    var jumpThrough = false
    var climbing = false
    var grabLadder = false
    var climb = 0
    
    func jfields_Body_():
        self.controls_pBody_ = J.jnewarray(0, null)
        return self
    
    func jinit_Body__0():
        super.jinit_JObject_0()
        self.jfields_Body_()
        return self

