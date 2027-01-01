# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDHedgehogMotion
extends JObject

const jinterfaces_GDHedgehogMotion = " "
const jclassname_GDHedgehogMotion = "org.allbinary.game.canvas.GDHedgehogMotion"
var bodies_pGDHedgehogMotion = null

func jfields_GDHedgehogMotion():
    self.bodies_pGDHedgehogMotion = IdentityHashMap.new().jinit_IdentityHashMap_0()
    return self

func jinit_GDHedgehogMotion_0():
    super.jinit_JObject_0()
    self.jfields_GDHedgehogMotion()
    return self

func body_1(layer):
    if ((not self.bodies_pGDHedgehogMotion.containsKey_1(layer))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN122181 = Body_.new().jinit_Body__1(layer)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.bodies_pGDHedgehogMotion.put_2(layer, jcN122181)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.bodies_pGDHedgehogMotion.get_1(layer)

func reset_0():
    self.bodies_pGDHedgehogMotion.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func control_2(layer, control):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_equals_1("Left", control):
        body.left = true
    elif J.s_equals_1("Right", control):
        body.right = true
    elif J.s_equals_1("Jump", control):
        body.jump = true
    if jexc_pending[0] and JThrowable.pending != null: return

static func approach_3(value, target, change):
    return (Math.min_2(target, (value + change)) if (value < target) else Math.max_2(target, (value - change)))

func step_17(layer, state, profile, milliseconds, name, controls, gravity, jump, maxSpeed, fallLimit, acceleration, airAcceleration, friction, braking, jumpReducer, originToFoot, sensor):
    var body = body_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return
    var anyType = layer.gdObject
    var foot = float(anyType.height)
    if controls:
        var jrN123049 = body.left
        var jcN123065 = state.held_1("Left")
        if jexc_pending[0] and JThrowable.pending != null: return
        body.left = (jrN123049 or jcN123065)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jrN123097 = body.right
        var jcN123113 = state.held_1("Right")
        if jexc_pending[0] and JThrowable.pending != null: return
        body.right = (jrN123097 or jcN123113)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jrN123145 = body.jump
        var jcN123161 = state.held_1("Space")
        if jexc_pending[0] and JThrowable.pending != null: return
        body.jump = (jrN123145 or jcN123161)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jrN123217 = body.x
    var jcN123235 = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (((Math.round_1(jrN123217) != jcN123235) or (Math.round_1(body.y) != layer.getYP_0()))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN123337 = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        body.x = float(jcN123337)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN123378 = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        body.y = float(jcN123378)
        if jexc_pending[0] and JThrowable.pending != null: return
        body.grounded = false
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not body.placed):
        body.y = (body.y - (foot - originToFoot))
        body.placed = true
    var direction = (((int(((1 if body.right else 0)) - ((1 if body.left else 0))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (((not body.jump) and body.previousJump) and (body.vy < ((-jump) * jumpReducer))):
        body.vy = ((-jump) * jumpReducer)
    var steps = Math.max_2(1, J.jd2i(Math.ceil_1((float(float(Math.min_2(100, milliseconds))) / 8.0))))
    if jexc_pending[0] and JThrowable.pending != null: return
    var dt = (float((float(Math.min_2(100, milliseconds)) * 0.001)) / float(steps))
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < steps)):
            var bottom = (body.y + foot)
            var rate = (((friction if (direction == 0) else ((braking if ((body.vx * float(direction)) < 0.0) else acceleration)))) if body.grounded else airAcceleration)
            if ((direction != 0) or body.grounded):
                var jcN124286 = GDHedgehogMotion.approach_3(body.vx, (float(direction) * maxSpeed), (rate * dt))
                if jexc_pending[0] and JThrowable.pending != null: return
                body.vx = jcN124286
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((body.grounded and body.jump) and (not body.previousJump)):
                body.vy = (-jump)
                body.grounded = false
            var dx = (body.vx * dt)
            body.x = (body.x + dx)
            body.vy = Math.min_2(fallLimit, (body.vy + (gravity * dt)))
            if jexc_pending[0] and JThrowable.pending != null: return
            var dy = (body.vy * dt)
            var snap = (Math.max_2(3, (Math.abs_1(dx) + 1.0)) if body.grounded else float(1))
            if jexc_pending[0] and JThrowable.pending != null: return
            var surface = profile.support_4((body.x + sensor), bottom, snap, Math.max_2(snap, dy))
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((body.vy >= 0.0) and Double.isFinite_1(surface))) and not (jexc_pending[0] and JThrowable.pending != null):
                body.y = (surface - foot)
                body.vy = 0.0
                body.grounded = true
            elif jexc_pending[0] and JThrowable.pending != null: return
            else:
                body.grounded = false
                body.y = (body.y + dy)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    anyType.setX_1_int(J.jd2i(Math.round_1(body.x)))
    if jexc_pending[0] and JThrowable.pending != null: return
    anyType.setY_1_int(J.jd2i(Math.round_1(body.y)))
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.updatePosition_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var prefix = (J.jstrs((J.jstrs("__behavior.") + J.jstrs(name))) + J.jstrs("."))
    state.variables.set_3(anyType, (J.jstrs(prefix) + J.jstrs("GroundSpeed")), body.vx)
    if jexc_pending[0] and JThrowable.pending != null: return
    state.variables.set_3(anyType, (J.jstrs(prefix) + J.jstrs("SpeedX")), body.vx)
    if jexc_pending[0] and JThrowable.pending != null: return
    state.variables.set_3(anyType, (J.jstrs(prefix) + J.jstrs("SpeedY")), body.vy)
    if jexc_pending[0] and JThrowable.pending != null: return
    state.variables.set_3(anyType, (J.jstrs(prefix) + J.jstrs("IsOnFloor")), body.grounded)
    if jexc_pending[0] and JThrowable.pending != null: return
    state.variables.set_3(anyType, (J.jstrs(prefix) + J.jstrs("IsJumping")), ((not body.grounded) and (body.vy < 0.0)))
    if jexc_pending[0] and JThrowable.pending != null: return
    state.variables.set_3(anyType, (J.jstrs(prefix) + J.jstrs("IsLeftKeyPressed")), body.left)
    if jexc_pending[0] and JThrowable.pending != null: return
    state.variables.set_3(anyType, (J.jstrs(prefix) + J.jstrs("IsRightKeyPressed")), body.right)
    if jexc_pending[0] and JThrowable.pending != null: return
    body.previousJump = body.jump
    body.left = false
    body.right = false
    body.jump = false
class Body_ extends JObject:
    const jinterfaces_Body_ = " "
    const jclassname_Body_ = "org.allbinary.game.canvas.Body"
    var x = 0.0
    var y = 0.0
    var vx = 0.0
    var vy = 0.0
    var grounded = false
    var placed = false
    var left = false
    var right = false
    var jump = false
    var previousJump = false
    
    func jfields_Body_():
        return self
    
    func jinit_Body__1(layer):
        super.jinit_JObject_0()
        self.jfields_Body_()
        var jcN120677 = layer.getXP_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.x = float(jcN120677)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN120713 = layer.getYP_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.y = float(jcN120713)
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
class Profile_ extends JObject:
    const jinterfaces_Profile_ = " "
    const jclassname_Profile_ = "org.allbinary.game.canvas.Profile"
    var edges_pProfile_ = null
    
    func jfields_Profile_():
        self.edges_pProfile_ = ArrayList.new().jinit_ArrayList_0()
        return self
    
    func jinit_Profile__1(encoded):
        super.jinit_JObject_0()
        self.jfields_Profile_()
        var index = 0
        while ((index < J.s_length_0(encoded))) and not (jexc_pending[0] and JThrowable.pending != null):
            var edge = J.jnewarray(4, 0)
            if true:
                var i = 0
                while ((i < J.jlen(edge))):
                    var end = J.s_indexOf_2(encoded, 44, index)
                    if jexc_pending[0] and JThrowable.pending != null: return self
                    var jcN121062 = J.s_substring_2(encoded, index, end)
                    if jexc_pending[0] and JThrowable.pending != null: return self
                    var jcN121045 = Integer.parseInt_1(jcN121062)
                    if jexc_pending[0] and JThrowable.pending != null: return self
                    edge[i] = jcN121045
                    if jexc_pending[0] and JThrowable.pending != null: return self
                    index = (((int(end + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    i = J.jint(i + 1)
            if jexc_pending[0] and JThrowable.pending != null: return self
            self.edges_pProfile_.add_1(edge)
            if jexc_pending[0] and JThrowable.pending != null: return self
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
    
    func support_4(x, bottom, above, below):
        var nearest = Double.POSITIVE_INFINITY
        if true:
            var i = 0
            var jfor1 = true
            while true:
                if jfor1:
                    jfor1 = false
                else:
                    i = J.jint(i + 1)
                if not (((i < self.edges_pProfile_.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
                var edge = self.edges_pProfile_.get_1(i)
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if ((x < float(edge[0])) or (x >= float(edge[2]))):
                    continue
                var y = (float(edge[1]) + (float((((x - float(edge[0]))) * float(((((int(edge[3] - edge[1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) / float(((((int(edge[2] - edge[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if (((bottom - above) <= y) and (y <= (bottom + below))):
                    nearest = Math.min_2(nearest, y)
                    if jexc_pending[0] and JThrowable.pending != null: return 0.0
                if jexc_pending[0] and JThrowable.pending != null: return 0.0
        if jexc_pending[0] and JThrowable.pending != null: return 0.0
        return nearest

