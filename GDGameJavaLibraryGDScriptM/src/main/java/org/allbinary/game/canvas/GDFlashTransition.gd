# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDFlashTransition
extends JObject

const jinterfaces_GDFlashTransition = " "
const jclassname_GDFlashTransition = "org.allbinary.game.canvas.GDFlashTransition"
var clock_pGDFlashTransition = null
var start_pGDFlashTransition = 0
var duration_pGDFlashTransition = 0
var color_pGDFlashTransition = 0
var opacity_pGDFlashTransition = 0
var type_pGDFlashTransition = null
var direction_pGDFlashTransition = null
var row_pGDFlashTransition = null
static var NONE = null
static func jget_NONE():
    jclinit_GDFlashTransition()
    return NONE
static func jset_NONE(value):
    jclinit_GDFlashTransition()
    NONE = value
    return value

static var jclinitstate_GDFlashTransition = false
static func jclinit_GDFlashTransition():
    if jclinitstate_GDFlashTransition:
        return
    jclinitstate_GDFlashTransition = true
    NONE = J.jnewarray(0, null)

func jfields_GDFlashTransition():
    self.row_pGDFlashTransition = J.jnewarray(0, 0)
    return self

func jinit_GDFlashTransition_6(clock, color, seconds, type, direction, opacity):
    jclinit_GDFlashTransition()
    super.jinit_JObject_0()
    self.jfields_GDFlashTransition()
    self.clock_pGDFlashTransition = clock
    var jcN108018 = clock.sceneTime_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.start_pGDFlashTransition = jcN108018
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.duration_pGDFlashTransition = Math.max_2(0, Math.round_1((seconds * 1000.0)))
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.color_pGDFlashTransition = (color & 0xffffff)
    self.opacity_pGDFlashTransition = (255 if (opacity <= 0) else Math.min_2(255, opacity))
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN108249 = J.s_isEmpty_0(type)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.type_pGDFlashTransition = ("Flash" if jcN108249 else type)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.direction_pGDFlashTransition = direction
    return self

func ended_0():
    return ((self.clock_pGDFlashTransition.sceneTime_0() - self.start_pGDFlashTransition) >= self.duration_pGDFlashTransition)

func progress_0():
    var jcN108575 = self.clock_pGDFlashTransition.sceneTime_0()
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var elapsed = Math.max_2(0, (jcN108575 - self.start_pGDFlashTransition))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    var t = (float(1) if (self.duration_pGDFlashTransition == 0) else Math.min_2(1.0, (float(float(elapsed)) / float(self.duration_pGDFlashTransition))))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equals_1(self.direction_pGDFlashTransition, "Backward"):
        return (1.0 - t)
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equals_1(self.direction_pGDFlashTransition, "Both"):
        return Math.min_2((2.0 * t), (2.0 * ((1.0 - t))))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return t

func paint_1(graphics):
    var progress = progress_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (progress <= 0.0):
        return
    var left = graphics.getClipX_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var top = graphics.getClipY_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var width = graphics.getClipWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var height = graphics.getClipHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((width <= 0) or (height <= 0)):
        return
    var jcN109259 = J.s_equals_1(self.type_pGDFlashTransition, "Flash")
    if jexc_pending[0] and JThrowable.pending != null: return
    var alpha = (J.jd2i(Math.round_1((progress * float(self.opacity_pGDFlashTransition)))) if jcN109259 else self.opacity_pGDFlashTransition)
    if jexc_pending[0] and JThrowable.pending != null: return
    if (alpha == 0):
        return
    var jcN109412 = J.s_equals_1(self.type_pGDFlashTransition, "Horizontal")
    if jexc_pending[0] and JThrowable.pending != null: return
    var w = (J.jd2i(Math.round_1((progress * float(width)))) if jcN109412 else width)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN109528 = J.s_equals_1(self.type_pGDFlashTransition, "Vertical")
    if jexc_pending[0] and JThrowable.pending != null: return
    var h = (J.jd2i(Math.round_1((progress * float(height)))) if jcN109528 else height)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((w == 0) or (h == 0)):
        return
    var circle = (J.s_equals_1(self.type_pGDFlashTransition, "Circular") and (progress < 1.0))
    if jexc_pending[0] and JThrowable.pending != null: return
    var radius = J.jd2i(Math.ceil_1(((((Math.hypot_2(width, height) * 0.5) + 1)) * progress)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (alpha == 255):
        var original = graphics.getColor_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        while true:
            graphics.setColor_1((J.jint(0xff000000) | self.color_pGDFlashTransition))
            if jexc_pending[0] and JThrowable.pending != null: break
            if circle:
                graphics.fillArc_6((((int((((int(left + J.jdiv(width, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + J.jdiv(height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(radius * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(radius * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, 360)
                if jexc_pending[0] and JThrowable.pending != null: break
            else:
                graphics.fillRect_4(left, top, w, h)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if true:
            var jfxN109955 = JThrowable.take() if jexc_pending[0] else null
            graphics.setColor_1(original)
            if jexc_pending[0] and JThrowable.pending != null: return
            if jfxN109955 != null: JThrowable.jraise(jfxN109955)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.jlen(self.row_pGDFlashTransition) < w):
        self.row_pGDFlashTransition = J.jnewarray(w, 0)
    Arrays.fill_2(self.row_pGDFlashTransition, ((J.jint(alpha << (24 & 31))) | self.color_pGDFlashTransition))
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var y = 0
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                y = J.jint(y + 1)
            if not (((y < h))): break
            var inset = 0
            if circle:
                var dy = (((int(y - J.jdiv(height, 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if ((Math.abs_1(dy) >= radius)) and not (jexc_pending[0] and JThrowable.pending != null):
                    continue
                elif jexc_pending[0] and JThrowable.pending != null: return
                if jexc_pending[0] and JThrowable.pending != null: return
                var half = J.jd2i(Math.sqrt_1(((float(radius) * float(radius)) - (float(dy) * float(dy)))))
                if jexc_pending[0] and JThrowable.pending != null: return
                inset = Math.max_2(0, (((int(J.jdiv(width, 2) - half) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            graphics.drawRGB_8(self.row_pGDFlashTransition, 0, w, (((int(left + inset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(top + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(w - (((int(2 * inset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1, true)
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

