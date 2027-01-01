# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDRectanglePath
extends JObject

const jinterfaces_GDRectanglePath = " "
const jclassname_GDRectanglePath = "org.allbinary.game.layer.GDRectanglePath"
var left_pGDRectanglePath = 0.0
var right_pGDRectanglePath = 0.0
var top_pGDRectanglePath = 0.0
var bottom_pGDRectanglePath = 0.0
var horizontal_pGDRectanglePath = 0.0
var vertical_pGDRectanglePath = 0.0
var progress_pGDRectanglePath = 0.0
var easing_pGDRectanglePath = ""
var previousX_pGDRectanglePath = 0
var previousY_pGDRectanglePath = 0
var clockwise_pGDRectanglePath = false
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDRectanglePath()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDRectanglePath()
    EMPTY = value
    return value

static var jclinitstate_GDRectanglePath = false
static func jclinit_GDRectanglePath():
    if jclinitstate_GDRectanglePath:
        return
    jclinitstate_GDRectanglePath = true
    EMPTY = GDRectanglePath.new().jinit_GDRectanglePath_0()

func jfields_GDRectanglePath():
    return self

func jinit_GDRectanglePath_0():
    jclinit_GDRectanglePath()
    super.jinit_JObject_0()
    self.jfields_GDRectanglePath()
    pass
    return self

func jinit_GDRectanglePath_8(layer, width, height, horizontal, vertical, clockwise, corner, easing):
    jclinit_GDRectanglePath()
    super.jinit_JObject_0()
    self.jfields_GDRectanglePath()
    var jcN108837 = layer.getXP_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.previousX_pGDRectanglePath = jcN108837
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN108873 = layer.getYP_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.previousY_pGDRectanglePath = jcN108873
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN108930 = J.s_contains_1(corner, "right")
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.left_pGDRectanglePath = (float(self.previousX_pGDRectanglePath) - ((width if jcN108930 else float(0))))
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN109009 = J.s_startsWith_1(corner, "Bottom")
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.top_pGDRectanglePath = (float(self.previousY_pGDRectanglePath) - ((height if jcN109009 else float(0))))
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.right_pGDRectanglePath = (self.left_pGDRectanglePath + width)
    self.bottom_pGDRectanglePath = (self.top_pGDRectanglePath + height)
    self.horizontal_pGDRectanglePath = Math.max_2(0.001, horizontal)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.vertical_pGDRectanglePath = Math.max_2(0.001, vertical)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.clockwise_pGDRectanglePath = clockwise
    self.easing_pGDRectanglePath = easing
    corner_1(corner)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func duration_0():
    return (2.0 * ((self.horizontal_pGDRectanglePath + self.vertical_pGDRectanglePath)))

func nearestCorner_2(x, y):
    var rightSide = (Math.abs_1((self.right_pGDRectanglePath - x)) < Math.abs_1((self.left_pGDRectanglePath - x)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var bottomSide = (Math.abs_1((self.bottom_pGDRectanglePath - y)) < Math.abs_1((self.top_pGDRectanglePath - y)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if bottomSide:
        corner_1(("Bottom-right corner" if rightSide else "Bottom-left corner"))
        if jexc_pending[0] and JThrowable.pending != null: return
    else:
        corner_1(("Top-right corner" if rightSide else "Top-left corner"))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func corner_1(corner):
    var jsw0 = corner
    var jfall0 = false
    while true:
        if jfall0 or jsw0 == "Top-right corner":
            jfall0 = true
            var jcN110060 = duration_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN110045 = (float(self.horizontal_pGDRectanglePath) / jcN110060)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.progress_pGDRectanglePath = jcN110045
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall0 or jsw0 == "Bottom-right corner":
            jfall0 = true
            self.progress_pGDRectanglePath = 0.5
            break
        if jfall0 or jsw0 == "Bottom-left corner":
            jfall0 = true
            var jcN110177 = duration_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN110162 = (float(self.horizontal_pGDRectanglePath) / jcN110177)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.progress_pGDRectanglePath = (0.5 + jcN110162)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall0 or not (jsw0 in ["Top-right corner", "Bottom-right corner", "Bottom-left corner"]):
            jfall0 = true
            self.progress_pGDRectanglePath = 0.0
        break
    if jexc_pending[0] and JThrowable.pending != null: return

func edge_0():
    var t = (self.progress_pGDRectanglePath * duration_0())
    if jexc_pending[0] and JThrowable.pending != null: return 0
    if (t < self.horizontal_pGDRectanglePath):
        return 0
    if (t < (self.horizontal_pGDRectanglePath + self.vertical_pGDRectanglePath)):
        return 1
    if (t < ((2.0 * self.horizontal_pGDRectanglePath) + self.vertical_pGDRectanglePath)):
        return 2
    return 3

func matches_1(condition):
    var edge = edge_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var moving = J.jrem(((((int(edge + ((0 if self.clockwise_pGDRectanglePath else 2))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 4)
    var jsw1 = condition
    var jfall1 = false
    while true:
        if jfall1 or jsw1 == "IsMovingClockwise":
            jfall1 = true
            return self.clockwise_pGDRectanglePath
        if jfall1 or jsw1 == "IsMovingRight":
            jfall1 = true
            return (moving == 0)
        if jfall1 or jsw1 == "IsMovingDown":
            jfall1 = true
            return (moving == 1)
        if jfall1 or jsw1 == "IsMovingLeft":
            jfall1 = true
            return (moving == 2)
        if jfall1 or jsw1 == "IsMovingUp":
            jfall1 = true
            return (moving == 3)
        if jfall1 or jsw1 == "IsOnTop":
            jfall1 = true
            return (edge == 0)
        if jfall1 or jsw1 == "IsOnRight":
            jfall1 = true
            return (edge == 1)
        if jfall1 or jsw1 == "IsOnBottom":
            jfall1 = true
            return (edge == 2)
        if jfall1 or jsw1 == "IsOnLeft":
            jfall1 = true
            return (edge == 3)
        if jfall1 or not (jsw1 in ["IsMovingClockwise", "IsMovingRight", "IsMovingDown", "IsMovingLeft", "IsMovingUp", "IsOnTop", "IsOnRight", "IsOnBottom", "IsOnLeft"]):
            jfall1 = true
            JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1(condition))
            return false
        break
    if jexc_pending[0] and JThrowable.pending != null: return false

func value_1(property):
    var jsw2 = property
    var jfall2 = false
    while true:
        if jfall2 or jsw2 == "HorizontalEdgeDuration":
            jfall2 = true
            return self.horizontal_pGDRectanglePath
        if jfall2 or jsw2 == "VerticalEdgeDuration":
            jfall2 = true
            return self.vertical_pGDRectanglePath
        if jfall2 or jsw2 == "Left":
            jfall2 = true
            return self.left_pGDRectanglePath
        if jfall2 or jsw2 == "Right":
            jfall2 = true
            return self.right_pGDRectanglePath
        if jfall2 or jsw2 == "Top":
            jfall2 = true
            return self.top_pGDRectanglePath
        if jfall2 or jsw2 == "Bottom":
            jfall2 = true
            return self.bottom_pGDRectanglePath
        if jfall2 or jsw2 == "Width":
            jfall2 = true
            return (self.right_pGDRectanglePath - self.left_pGDRectanglePath)
        if jfall2 or jsw2 == "Height":
            jfall2 = true
            return (self.bottom_pGDRectanglePath - self.top_pGDRectanglePath)
        if jfall2 or jsw2 == "LoopDuration":
            jfall2 = true
            return duration_0()
        if jfall2 or jsw2 == "CurrentTime":
            jfall2 = true
            return (self.progress_pGDRectanglePath * duration_0())
        if jfall2 or not (jsw2 in ["HorizontalEdgeDuration", "VerticalEdgeDuration", "Left", "Right", "Top", "Bottom", "Width", "Height", "LoopDuration", "CurrentTime"]):
            jfall2 = true
            JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1(property))
            return 0.0
        break
    if jexc_pending[0] and JThrowable.pending != null: return 0.0

func toggle_0():
    self.clockwise_pGDRectanglePath = (not self.clockwise_pGDRectanglePath)

func set_2(property, value):
    var jsw3 = property
    var jfall3 = false
    while true:
        if jfall3 or jsw3 == "SetLeft":
            jfall3 = true
            self.left_pGDRectanglePath = value
            break
        if jfall3 or jsw3 == "SetRight":
            jfall3 = true
            self.right_pGDRectanglePath = value
            break
        if jfall3 or jsw3 == "SetTop":
            jfall3 = true
            self.top_pGDRectanglePath = value
            break
        if jfall3 or jsw3 == "SetBottom":
            jfall3 = true
            self.bottom_pGDRectanglePath = value
            break
        if jfall3 or jsw3 == "SetHorizontalEdgeDuration":
            jfall3 = true
            self.horizontal_pGDRectanglePath = Math.max_2(0.001, value)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall3 or jsw3 == "SetVerticalEdgeDuration":
            jfall3 = true
            self.vertical_pGDRectanglePath = Math.max_2(0.001, value)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall3 or not (jsw3 in ["SetLeft", "SetRight", "SetTop", "SetBottom", "SetHorizontalEdgeDuration", "SetVerticalEdgeDuration"]):
            jfall3 = true
            JThrowable.jraise(IllegalArgumentException.new().jinit_IllegalArgumentException_1(property))
            return
        break
    if jexc_pending[0] and JThrowable.pending != null: return

func ease_1(t):
    if J.s_equals_1("easeInOutSine", self.easing_pGDRectanglePath):
        return (((1.0 - Math.cos_1((Math.PI_ * t)))) * 0.5)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equals_1("easeInOutBack", self.easing_pGDRectanglePath):
        var s = (1.70158 * 1.525)
        var x = ((2.0 * t) if (t < 0.5) else ((2.0 * t) - 2.0))
        return ((float(((x * x) * (((((s + 1.0)) * x) - s)))) / 2.0) if (t < 0.5) else (float(((((x * x) * (((((s + 1.0)) * x) + s))) + 2.0))) / 2.0))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equals_1("easeInOutQuad", self.easing_pGDRectanglePath):
        return (((2.0 * t) * t) if (t < 0.5) else (1.0 - ((2.0 * ((1.0 - t))) * ((1.0 - t)))))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return t

func step_2(layer, millis):
    if J.jsame(self, GDRectanglePath.EMPTY):
        return
    var dx = (((int(layer.getXP_0() - self.previousX_pGDRectanglePath) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    var dy = (((int(layer.getYP_0() - self.previousY_pGDRectanglePath) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.left_pGDRectanglePath = (self.left_pGDRectanglePath + float(dx))
    self.right_pGDRectanglePath = (self.right_pGDRectanglePath + float(dx))
    self.top_pGDRectanglePath = (self.top_pGDRectanglePath + float(dy))
    self.bottom_pGDRectanglePath = (self.bottom_pGDRectanglePath + float(dy))
    var time = (duration_0() * self.progress_pGDRectanglePath)
    if jexc_pending[0] and JThrowable.pending != null: return
    var edge = edge_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var x = self.left_pGDRectanglePath
    var y = self.top_pGDRectanglePath
    var width = (self.right_pGDRectanglePath - self.left_pGDRectanglePath)
    var height = (self.bottom_pGDRectanglePath - self.top_pGDRectanglePath)
    var jsw4 = edge
    var jfall4 = false
    while true:
        if jfall4 or jsw4 == 0:
            jfall4 = true
            var jcN113407 = (float(time) / self.horizontal_pGDRectanglePath)
            if jexc_pending[0] and JThrowable.pending != null: return
            x = (x + (width * ease_1(jcN113407)))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall4 or jsw4 == 1:
            jfall4 = true
            x = self.right_pGDRectanglePath
            var jcN113522 = (float(((time - self.horizontal_pGDRectanglePath))) / self.vertical_pGDRectanglePath)
            if jexc_pending[0] and JThrowable.pending != null: return
            y = (y + (height * ease_1(jcN113522)))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall4 or jsw4 == 2:
            jfall4 = true
            y = self.bottom_pGDRectanglePath
            var jcN113672 = (float((((time - self.horizontal_pGDRectanglePath) - self.vertical_pGDRectanglePath))) / self.horizontal_pGDRectanglePath)
            if jexc_pending[0] and JThrowable.pending != null: return
            x = (self.right_pGDRectanglePath - (width * ease_1(jcN113672)))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall4 or jsw4 == 3:
            jfall4 = true
            var jcN113811 = (float((((time - (2.0 * self.horizontal_pGDRectanglePath)) - self.vertical_pGDRectanglePath))) / self.vertical_pGDRectanglePath)
            if jexc_pending[0] and JThrowable.pending != null: return
            y = (self.bottom_pGDRectanglePath - (height * ease_1(jcN113811)))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall4 or not (jsw4 in [0, 1, 2, 3]):
            jfall4 = true
            JThrowable.jraise(IllegalStateException.new().jinit_IllegalStateException_0())
            return
        break
    if jexc_pending[0] and JThrowable.pending != null: return
    self.previousX_pGDRectanglePath = J.jd2i(Math.round_1(x))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.previousY_pGDRectanglePath = J.jd2i(Math.round_1(y))
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.gdObject.setX_1(self.previousX_pGDRectanglePath)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.gdObject.setY_1(self.previousY_pGDRectanglePath)
    if jexc_pending[0] and JThrowable.pending != null: return
    layer.updatePosition_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN114210 = duration_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN114150 = (float(float((((1 if self.clockwise_pGDRectanglePath else J.jint(-1))) * millis))) / ((1000.0 * jcN114210)))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.progress_pGDRectanglePath = (self.progress_pGDRectanglePath + jcN114150)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.progress_pGDRectanglePath = (self.progress_pGDRectanglePath - Math.floor_1(self.progress_pGDRectanglePath))
    if jexc_pending[0] and JThrowable.pending != null: return

