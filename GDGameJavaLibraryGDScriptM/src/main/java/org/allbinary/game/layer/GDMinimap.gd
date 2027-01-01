# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDMinimap
extends JObject

const jinterfaces_GDMinimap = " "
const jclassname_GDMinimap = "org.allbinary.game.layer.GDMinimap"
var dots_pGDMinimap = null
var pixels_pGDMinimap = null
var used_pGDMinimap = 0
var count_pGDMinimap = 0
var width_pGDMinimap = 0
var height_pGDMinimap = 0
var shiftX_pGDMinimap = 0
var shiftY_pGDMinimap = 0
var follow_pGDMinimap = false
var round_pGDMinimap = false
var rotate_pGDMinimap = false
var sweep_pGDMinimap = 0.0
var speed_pGDMinimap = 0.0
var focusX_pGDMinimap = 0.0
var focusY_pGDMinimap = 0.0
var angle_pGDMinimap = 0.0
var radiusX_pGDMinimap = 0.0
var radiusY_pGDMinimap = 0.0
var scaleX_pGDMinimap = 0.0
var scaleY_pGDMinimap = 0.0
static var NONE = null
static func jget_NONE():
    jclinit_GDMinimap()
    return NONE
static func jset_NONE(value):
    jclinit_GDMinimap()
    NONE = value
    return value

static var jclinitstate_GDMinimap = false
static func jclinit_GDMinimap():
    if jclinitstate_GDMinimap:
        return
    jclinitstate_GDMinimap = true
    NONE = GDMinimap.new().jinit_GDMinimap_0()

func jfields_GDMinimap():
    self.dots_pGDMinimap = ArrayList.new().jinit_ArrayList_0()
    self.pixels_pGDMinimap = J.jnewarray(0, 0)
    return self

func jinit_GDMinimap_0():
    jclinit_GDMinimap()
    super.jinit_JObject_0()
    self.jfields_GDMinimap()
    return self

func begin_14(map, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed):
    self.used_pGDMinimap = 0
    self.width_pGDMinimap = map.gdObject.width
    self.height_pGDMinimap = map.gdObject.height
    self.shiftX_pGDMinimap = shiftX
    self.shiftY_pGDMinimap = shiftY
    self.follow_pGDMinimap = follow
    self.round_pGDMinimap = round
    self.rotate_pGDMinimap = rotate
    self.speed_pGDMinimap = speed
    self.sweep_pGDMinimap = J.jfrem(((self.sweep_pGDMinimap + ((float(elapsed) * speed) * 0.001))), 360.0)
    self.focusX_pGDMinimap = (left + (float(areaWidth) / 2.0))
    self.focusY_pGDMinimap = (top + (float(areaHeight) / 2.0))
    self.angle_pGDMinimap = 0.0
    self.radiusX_pGDMinimap = Math.max_2(1, ((float(float(self.width_pGDMinimap)) / 2.0) - padding))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.radiusY_pGDMinimap = Math.max_2(1, ((float(float(self.height_pGDMinimap)) / 2.0) - padding))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN110306 = (float(self.radiusX_pGDMinimap) / Math.max_2(1, (range if follow else (float(areaWidth) / 2.0))))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.scaleX_pGDMinimap = jcN110306
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN110402 = (float(self.radiusY_pGDMinimap) / Math.max_2(1, (range if follow else (float(areaHeight) / 2.0))))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.scaleY_pGDMinimap = jcN110402
    if jexc_pending[0] and JThrowable.pending != null: return

func focus_1(candidates):
    if (((not self.follow_pGDMinimap) or (candidates.size_0() == 0))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var target = candidates.get_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN110940 = target.gdObject.CenterX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.focusX_pGDMinimap = float((((int((((int(jcN110940 + self.shiftX_pGDMinimap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - target.viewOriginX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN111021 = target.gdObject.CenterY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.focusY_pGDMinimap = float((((int((((int(jcN111021 + self.shiftY_pGDMinimap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - target.viewOriginY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if jexc_pending[0] and JThrowable.pending != null: return
    if self.rotate_pGDMinimap:
        var jcN111117 = target.gdObject.Angle_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        self.angle_pGDMinimap = float((-jcN111117))
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func mark_6(layers, color, shape, size, edge, rotateMarker):
    var rgb = GDRichText.rgb_1(color)
    if jexc_pending[0] and JThrowable.pending != null: return
    var cos = Math.cos_1(Math.toRadians_1(self.angle_pGDMinimap))
    if jexc_pending[0] and JThrowable.pending != null: return
    var sin = Math.sin_1(Math.toRadians_1(self.angle_pGDMinimap))
    if jexc_pending[0] and JThrowable.pending != null: return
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
            if layer.isDestroyed_0():
                continue
            if jexc_pending[0] and JThrowable.pending != null: return
            var dx = (float((((int((((int(layer.gdObject.CenterX_0() + self.shiftX_pGDMinimap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - layer.viewOriginX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - self.focusX_pGDMinimap)
            if jexc_pending[0] and JThrowable.pending != null: return
            var dy = (float((((int((((int(layer.gdObject.CenterY_0() + self.shiftY_pGDMinimap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - layer.viewOriginY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - self.focusY_pGDMinimap)
            if jexc_pending[0] and JThrowable.pending != null: return
            var x = ((((dx * cos) - (dy * sin))) * self.scaleX_pGDMinimap)
            var y = ((((dy * cos) + (dx * sin))) * self.scaleY_pGDMinimap)
            var distance = (Math.hypot_2((float(x) / self.radiusX_pGDMinimap), (float(y) / self.radiusY_pGDMinimap)) if self.round_pGDMinimap else Math.max_2(Math.abs_1((float(x) / self.radiusX_pGDMinimap)), Math.abs_1((float(y) / self.radiusY_pGDMinimap))))
            if jexc_pending[0] and JThrowable.pending != null: return
            if (distance > 1.0):
                if (not edge):
                    continue
                x = (float(x) / distance)
                if jexc_pending[0] and JThrowable.pending != null: return
                y = (float(y) / distance)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((self.used_pGDMinimap == self.dots_pGDMinimap.size_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                self.dots_pGDMinimap.add_1(J.jnewarray(6, 0))
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            var jtemp1 = self.used_pGDMinimap
            self.used_pGDMinimap = J.jint(self.used_pGDMinimap + 1)
            var dot = self.dots_pGDMinimap.get_1(jtemp1)
            if jexc_pending[0] and JThrowable.pending != null: return
            dot[0] = J.jd2i(Math.round_1(x))
            if jexc_pending[0] and JThrowable.pending != null: return
            dot[1] = J.jd2i(Math.round_1(y))
            if jexc_pending[0] and JThrowable.pending != null: return
            dot[2] = rgb
            dot[3] = Math.max_2(1, J.jd2i(Math.round_1((float(size) / 2.0))))
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN112676 = J.s_equals_1("Square", shape)
            if jexc_pending[0] and JThrowable.pending != null: return
            dot[4] = (4 if jcN112676 else (3 if J.s_equals_1("Triangle", shape) else (10 if J.s_equals_1("Star", shape) else (8 if J.s_equals_1("Diamond", shape) else 0))))
            if jexc_pending[0] and JThrowable.pending != null: return
            dot[5] = (J.jd2i(self.angle_pGDMinimap) + ((layer.gdObject.Angle_0() if rotateMarker else 0)))
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func finish_0():
    self.count_pGDMinimap = self.used_pGDMinimap

func line_5(x1, y1, x2, y2, rgb):
    var length = Math.max_2(1, Math.max_2(Math.abs_1((((int(x2 - x1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), Math.abs_1((((int(y2 - y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i <= length)):
            var jcN113404 = J.jtofloat(J.jtofloat(J.jtofloat(((((int(x2 - x1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * J.jtofloat(i)) / J.jtofloat(length))
            if jexc_pending[0] and JThrowable.pending != null: return
            var x = (((int(x1 + Math.round_f(jcN113404)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN113525 = J.jtofloat(J.jtofloat(J.jtofloat(((((int(y2 - y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * J.jtofloat(i)) / J.jtofloat(length))
            if jexc_pending[0] and JThrowable.pending != null: return
            var y = (((int(y1 + Math.round_f(jcN113525)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            if ((((x >= 0) and (x < self.width_pGDMinimap)) and (y >= 0)) and (y < self.height_pGDMinimap)):
                self.pixels_pGDMinimap[(((int((((int(y * self.width_pGDMinimap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (J.jint(0xff000000) | rgb)
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func paint_3(graphics, left, top):
    if ((self.width_pGDMinimap <= 0) or (self.height_pGDMinimap <= 0)):
        return
    if (J.jlen(self.pixels_pGDMinimap) != (((int(self.width_pGDMinimap * self.height_pGDMinimap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        self.pixels_pGDMinimap = J.jnewarray((((int(self.width_pGDMinimap * self.height_pGDMinimap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    else:
        Arrays.fill_2(self.pixels_pGDMinimap, 0)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var cx = J.jdiv(self.width_pGDMinimap, 2)
    var cy = J.jdiv(self.height_pGDMinimap, 2)
    if (self.speed_pGDMinimap != 0.0):
        line_5(cx, cy, (((int(cx + J.jd2i(((self.radiusX_pGDMinimap * Math.cos_1(Math.toRadians_1(self.sweep_pGDMinimap)))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(cy + J.jd2i(((self.radiusY_pGDMinimap * Math.sin_1(Math.toRadians_1(self.sweep_pGDMinimap)))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x55bb99)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        while ((i < self.count_pGDMinimap)):
            var dot = self.dots_pGDMinimap.get_1(i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var x = (((int(cx + dot[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var y = (((int(cy + dot[1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            var r = dot[3]
            if ((dot[4] == 0) or (dot[4] == 4)):
                if true:
                    var row = J.jint(-r)
                    while ((row <= r)):
                        var extent = (r if (dot[4] == 4) else J.jd2i(Math.sqrt_1((((int((((int(r * r) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - (((int(row * row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        line_5((((int(x - extent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(x + extent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), dot[2])
                        if jexc_pending[0] and JThrowable.pending != null: return
                        row = J.jint(row + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                var sides = (4 if (dot[4] == 8) else dot[4])
                var previousX = x
                var previousY = y
                if true:
                    var point = 0
                    while ((point <= sides)):
                        var jrN115044 = dot[5]
                        var jcN115060 = (float((float(point) * 360.0)) / float(sides))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var angle = Math.toRadians_1((float(jrN115044) + jcN115060))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var radius = (J.jdiv(r, 2) if ((sides == 10) and (J.jrem(point, 2) == 1)) else r)
                        var nextX = (((int(x + J.jd2i(Math.round_1((float(radius) * Math.cos_1(angle))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        var nextY = (((int(y + J.jd2i(Math.round_1((float(radius) * Math.sin_1(angle))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        if (point > 0):
                            line_5(previousX, previousY, nextX, nextY, dot[2])
                            if jexc_pending[0] and JThrowable.pending != null: return
                        if jexc_pending[0] and JThrowable.pending != null: return
                        previousX = nextX
                        previousY = nextY
                        point = J.jint(point + 1)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.drawRGB_8(self.pixels_pGDMinimap, 0, self.width_pGDMinimap, left, top, self.width_pGDMinimap, self.height_pGDMinimap, true)
    if jexc_pending[0] and JThrowable.pending != null: return

