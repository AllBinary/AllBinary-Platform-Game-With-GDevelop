# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDTurret
extends JObject

const jinterfaces_GDTurret = " "
const jclassname_GDTurret = "org.allbinary.game.layout.GDTurret"
var name = null
var minimum_pGDTurret = 0.0
var maximum_pGDTurret = 0.0
var speedMax_pGDTurret = 0.0
var acceleration_pGDTurret = 0.0
var deceleration_pGDTurret = 0.0
var rotate_pGDTurret = false
var origin_pGDTurret = 0.0
var angle_pGDTurret = 0.0
var speed_pGDTurret = 0.0
var clockwise_pGDTurret = false
var counterClockwise_pGDTurret = false
var moved_pGDTurret = false

func jfields_GDTurret():
    return self

func jinit_GDTurret_7(name, minimum, maximum, speedMax, acceleration, deceleration, rotate):
    super.jinit_JObject_0()
    self.jfields_GDTurret()
    self.name = name
    self.minimum_pGDTurret = minimum
    self.maximum_pGDTurret = maximum
    self.speedMax_pGDTurret = speedMax
    self.acceleration_pGDTurret = acceleration
    self.deceleration_pGDTurret = deceleration
    self.rotate_pGDTurret = rotate
    var jcN109657 = limit_1((float(((minimum + maximum))) / 2.0))
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.angle_pGDTurret = jcN109657
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.origin_pGDTurret = ((float(((minimum + maximum))) / 2.0) - 180.0)
    return self

static func degrees_1(value):
    return (value - (360.0 * Math.floor_1((float(value) / 360.0))))

func limit_1(value):
    if (self.minimum_pGDTurret == self.maximum_pGDTurret):
        return GDTurret.degrees_1(value)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if (self.minimum_pGDTurret < self.maximum_pGDTurret):
        return Math.max_2(self.minimum_pGDTurret, Math.min_2(self.maximum_pGDTurret, value))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return value

func target_3(anyType, x, y):
    var jcN110351 = anyType.Y_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var jcN110380 = anyType.X_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var direction = Math.toDegrees_1(Math.atan2_2((y - float(jcN110351)), (x - float(jcN110380))))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return (self.origin_pGDTurret + GDTurret.degrees_1((direction - self.origin_pGDTurret)))

func angle_0():
    return self.angle_pGDTurret

func moving_0():
    return self.moved_pGDTurret

func moveClockwise_0():
    self.clockwise_pGDTurret = true

func moveCounterClockwise_0():
    self.counterClockwise_pGDTurret = true

func moveToward_4(anyType, x, y, margin):
    var target = target_3(anyType, x, y)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.minimum_pGDTurret < self.maximum_pGDTurret):
        if (self.angle_pGDTurret > (target + margin)):
            moveCounterClockwise_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (self.angle_pGDTurret < (target - margin)):
            moveClockwise_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif (self.minimum_pGDTurret == self.maximum_pGDTurret):
        if ((GDTurret.degrees_1(((180.0 + target) - self.angle_pGDTurret)) < (180.0 - margin))) and not (jexc_pending[0] and JThrowable.pending != null):
            moveCounterClockwise_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if ((GDTurret.degrees_1(((180.0 + self.angle_pGDTurret) - target)) < (180.0 - margin))) and not (jexc_pending[0] and JThrowable.pending != null):
            moveClockwise_0()
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func aimToward_3(layer, x, y):
    var jcN111354 = target_3(layer.gdObject, x, y)
    if jexc_pending[0] and JThrowable.pending != null: return
    aim_2(layer, jcN111354)
    if jexc_pending[0] and JThrowable.pending != null: return

func aim_2(layer, value):
    var jcN111513 = limit_1(value)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.angle_pGDTurret = jcN111513
    if jexc_pending[0] and JThrowable.pending != null: return
    if self.rotate_pGDTurret:
        layer.gdObject.setAngle_2(J.jshort(J.jd2i(self.angle_pGDTurret)), layer)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func step_2(layer, elapsedMillis):
    var seconds = (float(float(elapsedMillis)) / 1000.0)
    if (self.clockwise_pGDTurret == self.counterClockwise_pGDTurret):
        if (self.speed_pGDTurret > 0.0):
            self.speed_pGDTurret = Math.max_2(0, (self.speed_pGDTurret - (self.deceleration_pGDTurret * seconds)))
            if jexc_pending[0] and JThrowable.pending != null: return
        elif (self.speed_pGDTurret < 0.0):
            self.speed_pGDTurret = Math.min_2(0, (self.speed_pGDTurret + (self.deceleration_pGDTurret * seconds)))
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        self.speed_pGDTurret = (self.speed_pGDTurret + (((self.acceleration_pGDTurret if self.clockwise_pGDTurret else (-self.acceleration_pGDTurret))) * seconds))
        self.speed_pGDTurret = Math.max_2((-self.speedMax_pGDTurret), Math.min_2(self.speedMax_pGDTurret, self.speed_pGDTurret))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    aim_2(layer, (self.angle_pGDTurret + (self.speed_pGDTurret * seconds)))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.moved_pGDTurret = (self.speed_pGDTurret != 0.0)
    self.clockwise_pGDTurret = false
    self.counterClockwise_pGDTurret = false

