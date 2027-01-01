# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDEventForces
extends JObject

const jinterfaces_GDEventForces = " "
const jclassname_GDEventForces = "org.allbinary.game.canvas.GDEventForces"
var motions_pGDEventForces = null

func jfields_GDEventForces():
    self.motions_pGDEventForces = WeakHashMap.new().jinit_WeakHashMap_0()
    return self

func jinit_GDEventForces_0():
    super.jinit_JObject_0()
    self.jfields_GDEventForces()
    return self

func setVelocity_3(layer, x, y):
    var motion = Motion.new().jinit_Motion_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    motion.vx = x
    motion.vy = y
    self.motions_pGDEventForces.put_2(layer.gdObject, motion)
    if jexc_pending[0] and JThrowable.pending != null: return

func add_3(layer, degrees, speed):
    if ((not self.motions_pGDEventForces.containsKey_1(layer.gdObject))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jrN109217 = layer.gdObject
        var jcN109233 = Motion.new().jinit_Motion_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.motions_pGDEventForces.put_2(jrN109217, jcN109233)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var motion = self.motions_pGDEventForces.get_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return
    motion.vx = (motion.vx + (Math.cos_1(Math.toRadians_1(degrees)) * speed))
    if jexc_pending[0] and JThrowable.pending != null: return
    motion.vy = (motion.vy + (Math.sin_1(Math.toRadians_1(degrees)) * speed))
    if jexc_pending[0] and JThrowable.pending != null: return

func speed_1(layer):
    if ((not self.motions_pGDEventForces.containsKey_1(layer.gdObject))) and not (jexc_pending[0] and JThrowable.pending != null):
        return 0.0
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var motion = self.motions_pGDEventForces.get_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return Math.hypot_2(motion.vx, motion.vy)

func angle_1(layer):
    if ((not self.motions_pGDEventForces.containsKey_1(layer.gdObject))) and not (jexc_pending[0] and JThrowable.pending != null):
        return float(layer.gdObject.ForceAngle_0())
    elif jexc_pending[0] and JThrowable.pending != null: return 0.0
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var motion = self.motions_pGDEventForces.get_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return J.jfrem(((360.0 + Math.toDegrees_1(Math.atan2_2(motion.vy, motion.vx)))), 360.0)

func reflectNormal_3(layer, nx, ny):
    if ((not self.motions_pGDEventForces.containsKey_1(layer.gdObject))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var motion = self.motions_pGDEventForces.get_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return
    var dot = ((motion.vx * nx) + (motion.vy * ny))
    if (dot >= 0.0):
        return
    motion.vx = (motion.vx - ((2.0 * dot) * nx))
    motion.vy = (motion.vy - ((2.0 * dot) * ny))
    motion.xFraction = 0.0
    motion.yFraction = 0.0

func reflect_3(layer, horizontal, sign):
    if ((not self.motions_pGDEventForces.containsKey_1(layer.gdObject))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var motion = self.motions_pGDEventForces.get_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return
    if horizontal:
        motion.vx = (float(sign) * Math.abs_1(motion.vx))
        if jexc_pending[0] and JThrowable.pending != null: return
        motion.xFraction = 0.0
    else:
        motion.vy = (float(sign) * Math.abs_1(motion.vy))
        if jexc_pending[0] and JThrowable.pending != null: return
        motion.yFraction = 0.0
    if jexc_pending[0] and JThrowable.pending != null: return

func stop_1(layer):
    self.motions_pGDEventForces.remove_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.StopForce_0()
    if jexc_pending[0] and JThrowable.pending != null: return

func impulse_4(layer, degrees, speed, elapsed):
    if (((elapsed <= 0) or layer.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not self.motions_pGDEventForces.containsKey_1(layer.gdObject))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jrN111290 = layer.gdObject
        var jcN111306 = Motion.new().jinit_Motion_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.motions_pGDEventForces.put_2(jrN111290, jcN111306)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var motion = self.motions_pGDEventForces.get_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return
    var distance = (float((speed * float(elapsed))) / 1000.0)
    advance_5(layer, motion, (Math.cos_1(Math.toRadians_1(degrees)) * distance), (Math.sin_1(Math.toRadians_1(degrees)) * distance), elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return

func component_3(layer, horizontal, frame):
    var motion = self.motions_pGDEventForces.get_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (motion == null):
        return 0.0
    var base = (motion.vx if horizontal else motion.vy)
    if (motion.impulseFrame != frame):
        return base
    return (base + ((motion.frameX if horizontal else motion.frameY)))

func impulseXY_4(layer, vx, vy, elapsed):
    moveBy_4(layer, (float((vx * float(elapsed))) / 1000.0), (float((vy * float(elapsed))) / 1000.0), elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return

func impulseXY_5(layer, vx, vy, elapsed, frame):
    impulseXY_4(layer, vx, vy, elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return
    var motion = self.motions_pGDEventForces.get_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (motion.impulseFrame != frame):
        motion.frameX = 0.0
        motion.frameY = 0.0
        motion.impulseFrame = frame
    motion.frameX = (motion.frameX + vx)
    motion.frameY = (motion.frameY + vy)

func moveBy_4(layer, dx, dy, elapsed):
    if ((not self.motions_pGDEventForces.containsKey_1(layer.gdObject))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jrN112833 = layer.gdObject
        var jcN112849 = Motion.new().jinit_Motion_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.motions_pGDEventForces.put_2(jrN112833, jcN112849)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN112890 = self.motions_pGDEventForces.get_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return
    advance_5(layer, jcN112890, dx, dy, elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return

func rotate_2(layer, degrees):
    if ((not self.motions_pGDEventForces.containsKey_1(layer.gdObject))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jrN113134 = layer.gdObject
        var jcN113150 = Motion.new().jinit_Motion_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.motions_pGDEventForces.put_2(jrN113134, jcN113150)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var motion = self.motions_pGDEventForces.get_1(layer.gdObject)
    if jexc_pending[0] and JThrowable.pending != null: return
    motion.angleFraction = (motion.angleFraction + degrees)
    var turn = J.jd2i(Math.round_1(motion.angleFraction))
    if jexc_pending[0] and JThrowable.pending != null: return
    motion.angleFraction = (motion.angleFraction - float(turn))
    if (turn != 0):
        var jrN113414 = layer.gdObject
        var jcN113442 = layer.gdObject.Angle_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jrN113414.setAngle_2(J.jshort(((((int(jcN113442 + turn) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), layer)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func advance_5(layer, motion, x, y, elapsed):
    motion.xFraction = (motion.xFraction + x)
    motion.yFraction = (motion.yFraction + y)
    var dx = J.jd2i(Math.round_1(motion.xFraction))
    if jexc_pending[0] and JThrowable.pending != null: return
    var dy = J.jd2i(Math.round_1(motion.yFraction))
    if jexc_pending[0] and JThrowable.pending != null: return
    motion.xFraction = (motion.xFraction - float(dx))
    motion.yFraction = (motion.yFraction - float(dy))
    var jcN113873 = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN113902 = layer.getYP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN113927 = layer.getZP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.setPosition_3((((int(jcN113873 + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(jcN113902 + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), jcN113927)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.updateGDObject_1(elapsed)
    if jexc_pending[0] and JThrowable.pending != null: return

func step_2(layers, elapsed):
    if (elapsed <= 0):
        return
    if true:
        var i = 0
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                i = J.jint(i + 1)
            if not (((i < layers.size_0())) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var layer = layers.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN114236 = self.motions_pGDEventForces.containsKey_1(layer.gdObject)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((not jcN114236) or layer.isDestroyed_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var motion = self.motions_pGDEventForces.get_1(layer.gdObject)
            if jexc_pending[0] and JThrowable.pending != null: return
            advance_5(layer, motion, (float((motion.vx * float(elapsed))) / 1000.0), (float((motion.vy * float(elapsed))) / 1000.0), elapsed)
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func reset_0():
    self.motions_pGDEventForces.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
class Motion extends JObject:
    const jinterfaces_Motion = " "
    const jclassname_Motion = "org.allbinary.game.canvas.Motion"
    var vx = 0.0
    var vy = 0.0
    var xFraction = 0.0
    var yFraction = 0.0
    var angleFraction = 0.0
    var impulseFrame = J.jint(-1)
    var frameX = 0.0
    var frameY = 0.0
    
    func jfields_Motion():
        return self
    
    func jinit_Motion_0():
        super.jinit_JObject_0()
        self.jfields_Motion()
        return self

