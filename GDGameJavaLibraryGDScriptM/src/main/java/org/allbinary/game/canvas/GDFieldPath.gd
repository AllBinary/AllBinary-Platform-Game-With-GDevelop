# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDFieldPath
extends JObject

const jinterfaces_GDFieldPath = " "
const jclassname_GDFieldPath = "org.allbinary.game.canvas.GDFieldPath"
var width_pGDFieldPath = 0.0
var height_pGDFieldPath = 0.0
var minimumLength_pGDFieldPath = 0.0
var x_pGDFieldPath = null
var y_pGDFieldPath = null
var count_pGDFieldPath = 0
var frame_pGDFieldPath = J.jint(-1)
var length_pGDFieldPath = 0.0
var start_pGDFieldPath = false
var vertex_pGDFieldPath = false
var done_pGDFieldPath = false
var drawing_pGDFieldPath = false
var hitX = 0.0
var hitY = 0.0

func jfields_GDFieldPath():
    self.x_pGDFieldPath = J.jnewarray(32, 0.0)
    self.y_pGDFieldPath = J.jnewarray(32, 0.0)
    return self

func jinit_GDFieldPath_3(width, height, minimumLength):
    super.jinit_JObject_0()
    self.jfields_GDFieldPath()
    self.width_pGDFieldPath = Math.max_2(1, width)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.height_pGDFieldPath = Math.max_2(1, height)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.minimumLength_pGDFieldPath = minimumLength
    return self

func append_2(x, y):
    if (self.count_pGDFieldPath == J.jlen(self.x_pGDFieldPath)):
        var jcN109052 = Arrays.copyOf_2(self.x_pGDFieldPath, (((int(self.count_pGDFieldPath * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        self.x_pGDFieldPath = jcN109052
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN109122 = Arrays.copyOf_2(self.y_pGDFieldPath, (((int(self.count_pGDFieldPath * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return
        self.y_pGDFieldPath = jcN109122
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (self.count_pGDFieldPath > 0):
        self.length_pGDFieldPath = (((int(self.length_pGDFieldPath + Math.hypot_2((self.x_pGDFieldPath[(((int(self.count_pGDFieldPath - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] - x), (self.y_pGDFieldPath[(((int(self.count_pGDFieldPath - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] - y))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.x_pGDFieldPath[self.count_pGDFieldPath] = x
    self.y_pGDFieldPath[self.count_pGDFieldPath] = y
    self.count_pGDFieldPath = J.jint(self.count_pGDFieldPath + 1)

func reset_3(down, x, y):
    self.start_pGDFieldPath = false
    self.vertex_pGDFieldPath = false
    self.done_pGDFieldPath = false
    self.drawing_pGDFieldPath = down
    self.count_pGDFieldPath = 0
    self.length_pGDFieldPath = 0
    if down:
        append_2(x, y)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func step_4(frame, down, x, y):
    if (self.frame_pGDFieldPath == frame):
        return false
    self.frame_pGDFieldPath = frame
    self.start_pGDFieldPath = false
    self.vertex_pGDFieldPath = false
    self.done_pGDFieldPath = false
    if ((not self.drawing_pGDFieldPath) and down):
        reset_3(true, x, y)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.start_pGDFieldPath = true
    elif self.drawing_pGDFieldPath:
        var last = (((int(self.count_pGDFieldPath - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var jcN110071 = (float(x) / self.width_pGDFieldPath)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var jcN110114 = (float(self.x_pGDFieldPath[last]) / self.width_pGDFieldPath)
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (((Math.floor_1(jcN110071) != Math.floor_1(jcN110114)) or (Math.floor_1((float(y) / self.height_pGDFieldPath)) != Math.floor_1((float(self.y_pGDFieldPath[last]) / self.height_pGDFieldPath))))) and not (jexc_pending[0] and JThrowable.pending != null):
            append_2(x, y)
            if jexc_pending[0] and JThrowable.pending != null: return false
            self.vertex_pGDFieldPath = true
        elif jexc_pending[0] and JThrowable.pending != null: return false
        if jexc_pending[0] and JThrowable.pending != null: return false
        if (not down):
            self.drawing_pGDFieldPath = false
            self.done_pGDFieldPath = (float(self.length_pGDFieldPath) >= self.minimumLength_pGDFieldPath)
            self.vertex_pGDFieldPath = false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

func condition_1(type):
    if J.s_endsWith_1(type, "::PathIsStarted"):
        return self.start_pGDFieldPath
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_endsWith_1(type, "::VertexIsAdded"):
        return self.vertex_pGDFieldPath
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_endsWith_1(type, "::PathIsDone"):
        return self.done_pGDFieldPath
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_endsWith_1(type, "::IsDrawingPath"):
        return self.drawing_pGDFieldPath
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_endsWith_1(type, "::PathIsLongEnough"):
        return (float(self.length_pGDFieldPath) >= self.minimumLength_pGDFieldPath)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if J.s_endsWith_1(type, "::HasIntersection"):
        return crossed_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func crossed_0():
    var last = (((int(self.count_pGDFieldPath - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (last < 3):
        return false
    var ax = self.x_pGDFieldPath[(((int(last - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
    var ay = self.y_pGDFieldPath[(((int(last - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
    var dx = (self.x_pGDFieldPath[last] - ax)
    var dy = (self.y_pGDFieldPath[last] - ay)
    if true:
        var i = 1
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                i = J.jint(i + 1)
            if not (((i < (((int(last - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))): break
            var ex = (self.x_pGDFieldPath[i] - self.x_pGDFieldPath[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
            var ey = (self.y_pGDFieldPath[i] - self.y_pGDFieldPath[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
            var divisor = ((dx * ey) - (dy * ex))
            if (divisor == 0.0):
                continue
            var ux = (self.x_pGDFieldPath[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] - ax)
            var uy = (self.y_pGDFieldPath[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] - ay)
            var t = (float((((ux * ey) - (uy * ex)))) / divisor)
            if jexc_pending[0] and JThrowable.pending != null: return false
            var u = (float((((ux * dy) - (uy * dx)))) / divisor)
            if jexc_pending[0] and JThrowable.pending != null: return false
            if ((((t >= 0.0) and (t <= 1.0)) and (u >= 0.0)) and (u <= 1.0)):
                self.hitX = (ax + (t * dx))
                self.hitY = (ay + (t * dy))
                return true
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func intersects_3(field, x, y):
    if true:
        var i = 0
        while ((i <= self.count_pGDFieldPath)):
            var px = (x if (i == self.count_pGDFieldPath) else self.x_pGDFieldPath[i])
            var py = (y if (i == self.count_pGDFieldPath) else self.y_pGDFieldPath[i])
            if field.contains_2(px, py):
                self.hitX = px
                self.hitY = py
                return true
            if jexc_pending[0] and JThrowable.pending != null: return false
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return false

func deposit_1(field):
    if true:
        var i = 1
        while ((i < self.count_pGDFieldPath)):
            field.stroke_7(self.x_pGDFieldPath[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], self.y_pGDFieldPath[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)], self.x_pGDFieldPath[i], self.y_pGDFieldPath[i], 10.0, 1.5, false)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func display_3(layer, x, y):
    if (not (J.jinstanceof(layer.primitiveDrawing, "GDPrimitiveDrawing"))):
        return
    var painter = layer.primitiveDrawing
    painter.clearShapes_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not self.drawing_pGDFieldPath):
        return
    if true:
        var i = 1
        while ((i <= self.count_pGDFieldPath)):
            var px = (x if (i == self.count_pGDFieldPath) else self.x_pGDFieldPath[i])
            var py = (y if (i == self.count_pGDFieldPath) else self.y_pGDFieldPath[i])
            var jrN113396 = self.x_pGDFieldPath[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            var jcN113433 = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jrN113457 = self.y_pGDFieldPath[(((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            var jcN113494 = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN113531 = layer.getXP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN113568 = layer.getYP_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            painter.draw_6(false, (((int(J.jd2i(jrN113396) - jcN113433) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jd2i(jrN113457) - jcN113494) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jd2i(px) - jcN113531) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.jd2i(py) - jcN113568) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 4)
            if jexc_pending[0] and JThrowable.pending != null: return
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

