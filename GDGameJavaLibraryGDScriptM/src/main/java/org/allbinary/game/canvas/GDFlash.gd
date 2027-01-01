# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDFlash
extends JObject

const jinterfaces_GDFlash = " "
const jclassname_GDFlash = "org.allbinary.game.canvas.GDFlash"
var kind_pGDFlash = null
var halfPeriod_pGDFlash = 0.0
var elapsed_pGDFlash = 0
var duration_pGDFlash = 0
var running_pGDFlash = false
var original_pGDFlash = false
var opacity_pGDFlash = 0.0
var target_pGDFlash = 0.0
var color_pGDFlash = null
var tint_pGDFlash = null
var effect_pGDFlash = ""

func jfields_GDFlash():
    return self

func jinit_GDFlash_2(kind, period):
    super.jinit_JObject_0()
    self.jfields_GDFlash()
    self.kind_pGDFlash = kind
    self.halfPeriod_pGDFlash = period
    return self

func running_0():
    return self.running_pGDFlash

func period_0():
    return self.halfPeriod_pGDFlash

func period_1(seconds):
    self.halfPeriod_pGDFlash = Math.max_2(0.001, seconds)
    if jexc_pending[0] and JThrowable.pending != null: return

func start_6(layer, state, seconds, tint, target, effect):
    if ((self.running_pGDFlash and (not J.s_equals_1(self.effect_pGDFlash, effect)))) and not (jexc_pending[0] and JThrowable.pending != null):
        stop_2(layer, state)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not self.running_pGDFlash):
        self.color_pGDFlash = layer.gdObject.basicColor
        self.opacity_pGDFlash = layer.gdObject.opacity
        var jcN115534 = J.s_equals_1(self.kind_pGDFlash, "FlashEffect")
        if jexc_pending[0] and JThrowable.pending != null: return
        self.original_pGDFlash = (Boolean.parseBoolean_1(state.effects_1(layer).getOrDefault_2(effect, "false")) if jcN115534 else layer.isVisible_0())
        if jexc_pending[0] and JThrowable.pending != null: return
        self.running_pGDFlash = true
        self.elapsed_pGDFlash = 0
    if jexc_pending[0] and JThrowable.pending != null: return
    self.tint_pGDFlash = tint
    self.effect_pGDFlash = effect
    self.target_pGDFlash = Math.max_2(0, Math.min_2(255, target))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.duration_pGDFlash = ((self.elapsed_pGDFlash + Math.max_2(1, Math.round_1((seconds * 1000.0)))) if (seconds > 0.0) else 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    step_3(layer, state, 0)
    if jexc_pending[0] and JThrowable.pending != null: return

func stop_2(layer, state):
    if self.running_pGDFlash:
        self.running_pGDFlash = false
        apply_4(layer, state, false, 0.0)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func step_3(layer, state, delta):
    if (not self.running_pGDFlash):
        return
    self.elapsed_pGDFlash = (self.elapsed_pGDFlash + delta)
    if ((self.duration_pGDFlash > 0) and (self.elapsed_pGDFlash >= self.duration_pGDFlash)):
        stop_2(layer, state)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var phase = J.jfrem((float(float(self.elapsed_pGDFlash)) / Math.max_2(1.0, (1000.0 * self.halfPeriod_pGDFlash))), 2.0)
    if jexc_pending[0] and JThrowable.pending != null: return
    var t = (phase if (phase <= 1.0) else (2.0 - phase))
    var ease = ((((4.0 * t) * t) * t) if (t < 0.5) else (1.0 - (((4.0 * ((1.0 - t))) * ((1.0 - t))) * ((1.0 - t)))))
    apply_4(layer, state, (phase < 1.0), ease)
    if jexc_pending[0] and JThrowable.pending != null: return

func apply_4(layer, state, on, ease):
    var jsw0 = self.kind_pGDFlash
    var jfall0 = false
    while true:
        if jfall0 or jsw0 == "Flash":
            jfall0 = true
            layer.setVisible_1((on != self.original_pGDFlash))
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall0 or jsw0 == "FlashColor":
            jfall0 = true
            layer.gdObject.basicColor = (self.tint_pGDFlash if on else self.color_pGDFlash)
            layer.setBasicColor_1(layer.gdObject.basicColor)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall0 or jsw0 == "FlashOpacity":
            jfall0 = true
            layer.gdObject.opacity = J.jtofloat(((float(self.opacity_pGDFlash) + (((self.target_pGDFlash - float(self.opacity_pGDFlash))) * ease))))
            layer.updateGDObject_1(0)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        if jfall0 or jsw0 == "FlashEffect":
            jfall0 = true
            var jcN117389 = state.effects_1(layer)
            if jexc_pending[0] and JThrowable.pending != null: return
            var jcN117429 = Boolean.toString_1((on != self.original_pGDFlash))
            if jexc_pending[0] and JThrowable.pending != null: return
            jcN117389.put_2(self.effect_pGDFlash, jcN117429)
            if jexc_pending[0] and JThrowable.pending != null: return
            break
        break
    if jexc_pending[0] and JThrowable.pending != null: return

