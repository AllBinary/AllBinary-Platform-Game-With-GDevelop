# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDButtonEffect
extends JObject

const jinterfaces_GDButtonEffect = " "
const jclassname_GDButtonEffect = "org.allbinary.game.layer.GDButtonEffect"
var mode_pGDButtonEffect = ""
var state_pGDButtonEffect = ""
var target_pGDButtonEffect = ""
var easing_pGDButtonEffect = ""
var start_pGDButtonEffect = 0
var duration_pGDButtonEffect = 0
var from_pGDButtonEffect = 0.0
var to_pGDButtonEffect = 0.0
var value_pGDButtonEffect = 0.0
var color_pGDButtonEffect = 0xffffff
var fromColor_pGDButtonEffect = 0
var toColor_pGDButtonEffect = 0
var source_pGDButtonEffect = null
var output_pGDButtonEffect = null
var width_pGDButtonEffect = 0
var height_pGDButtonEffect = 0
var drawWidth_pGDButtonEffect = 0
var drawHeight_pGDButtonEffect = 0
var thickness_pGDButtonEffect = 0
var edge_pGDButtonEffect = 0
var outlined_pGDButtonEffect = false
var outline_pGDButtonEffect = null
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDButtonEffect()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDButtonEffect()
    EMPTY = value
    return value

static var jclinitstate_GDButtonEffect = false
static func jclinit_GDButtonEffect():
    if jclinitstate_GDButtonEffect:
        return
    jclinitstate_GDButtonEffect = true
    EMPTY = GDButtonEffect.new().jinit_GDButtonEffect_0()

func jfields_GDButtonEffect():
    self.source_pGDButtonEffect = J.jnewarray(0, 0)
    self.output_pGDButtonEffect = J.jnewarray(0, 0)
    self.outline_pGDButtonEffect = J.jnewarray(0, 0)
    return self

func jinit_GDButtonEffect_0():
    jclinit_GDButtonEffect()
    super.jinit_JObject_0()
    self.jfields_GDButtonEffect()
    pass
    return self

func jinit_GDButtonEffect_4(mode, asset, thickness, outline):
    jclinit_GDButtonEffect()
    super.jinit_JObject_0()
    self.jfields_GDButtonEffect()
    self.mode_pGDButtonEffect = mode
    self.thickness_pGDButtonEffect = thickness
    if ((not J.s_isEmpty_0(outline))) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN113822 = GDRichText.rgb_1(outline)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.edge_pGDButtonEffect = jcN113822
        if jexc_pending[0] and JThrowable.pending != null: return self
    elif jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN113861 = J.s_endsWith_1(mode, "ButtonAnimationName")
    if jexc_pending[0] and JThrowable.pending != null: return self
    if ((jcN113861 or J.s_endsWith_1(mode, "ButtonAngleTween"))) and not (jexc_pending[0] and JThrowable.pending != null):
        return self
    elif jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    var image = GDWorldImage.load_1(asset)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN113998 = image.getWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.width_pGDButtonEffect = jcN113998
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN114034 = image.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.height_pGDButtonEffect = jcN114034
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.source_pGDButtonEffect = J.jnewarray((((int(self.width_pGDButtonEffect * self.height_pGDButtonEffect) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    image.getRGB_7(self.source_pGDButtonEffect, 0, self.width_pGDButtonEffect, 0, 0, self.width_pGDButtonEffect, self.height_pGDButtonEffect)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func target_0():
    return self.target_pGDButtonEffect

func value_0():
    return self.value_pGDButtonEffect

func color_0():
    return self.color_pGDButtonEffect

func ease_1(t):
    if J.s_equals_1("easeOutQuad", self.easing_pGDButtonEffect):
        return (t * ((2.0 - t)))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equals_1("easeInOutQuad", self.easing_pGDButtonEffect):
        return (((2.0 * t) * t) if (t < 0.5) else (1.0 - ((2.0 * ((1.0 - t))) * ((1.0 - t)))))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    if J.s_equals_1("easeOutBounce", self.easing_pGDButtonEffect):
        if (t < (float(1.0) / 2.75)):
            return ((7.5625 * t) * t)
        var shift = (1.5 if (t < (float(2.0) / 2.75)) else (2.25 if (t < (float(2.5) / 2.75)) else 2.625))
        var bump = (t - (float(shift) / 2.75))
        return (((7.5625 * bump) * bump) + ((0.75 if (shift == 1.5) else (0.9375 if (shift == 2.25) else 0.984375))))
    if jexc_pending[0] and JThrowable.pending != null: return 0.0
    return t

func update_6(layer, next, requested, now, easing, millis):
    var changed = (not J.s_equals_1(next, self.state_pGDButtonEffect))
    if jexc_pending[0] and JThrowable.pending != null: return
    if changed:
        var jcN115244 = J.s_isEmpty_0(self.state_pGDButtonEffect)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.duration_pGDButtonEffect = (0 if jcN115244 else millis)
        if jexc_pending[0] and JThrowable.pending != null: return
        self.state_pGDButtonEffect = next
        self.start_pGDButtonEffect = now
        self.easing_pGDButtonEffect = easing
        self.target_pGDButtonEffect = requested
        if J.s_endsWith_1(self.mode_pGDButtonEffect, "ButtonAnimationName"):
            var jcN115435 = J.s_isEmpty_0(requested)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((not jcN115435) and layer.gdObject.setAnimation_1(layer.gdObject.getAnimation_1(requested)))) and not (jexc_pending[0] and JThrowable.pending != null):
                layer.resetAnimation_0()
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            return
        if jexc_pending[0] and JThrowable.pending != null: return
        if J.s_endsWith_1(self.mode_pGDButtonEffect, "ButtonColorTintTween"):
            self.fromColor_pGDButtonEffect = self.color_pGDButtonEffect
            var jcN115752 = GDRichText.rgb_1(requested)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.toColor_pGDButtonEffect = jcN115752
            if jexc_pending[0] and JThrowable.pending != null: return
        elif ((not J.s_endsWith_1(self.mode_pGDButtonEffect, "ButtonObjectEffects"))) and not (jexc_pending[0] and JThrowable.pending != null):
            self.from_pGDButtonEffect = self.value_pGDButtonEffect
            var jcN115666 = Double.parseDouble_1(requested)
            if jexc_pending[0] and JThrowable.pending != null: return
            self.to_pGDButtonEffect = jcN115666
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
    elif (self.duration_pGDButtonEffect == 0):
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    var elapsed = Math.max_2(0, (now - self.start_pGDButtonEffect))
    if jexc_pending[0] and JThrowable.pending != null: return
    if (elapsed >= self.duration_pGDButtonEffect):
        self.duration_pGDButtonEffect = 0
    var progress = (float(1) if (self.duration_pGDButtonEffect == 0) else ease_1((float(float(elapsed)) / float(self.duration_pGDButtonEffect))))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.value_pGDButtonEffect = (self.from_pGDButtonEffect + (((self.to_pGDButtonEffect - self.from_pGDButtonEffect)) * progress))
    if J.s_endsWith_1(self.mode_pGDButtonEffect, "ButtonAngleTween"):
        layer.gdObject.setAngle_2(J.jshort(Math.round_1(self.value_pGDButtonEffect)), layer)
        if jexc_pending[0] and JThrowable.pending != null: return
        return
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_endsWith_1(self.mode_pGDButtonEffect, "ButtonScaleTween"):
        layer.gdObject.scaleX = J.jtofloat(self.value_pGDButtonEffect)
        layer.gdObject.scaleY = J.jtofloat(self.value_pGDButtonEffect)
    if jexc_pending[0] and JThrowable.pending != null: return
    if J.s_endsWith_1(self.mode_pGDButtonEffect, "ButtonColorTintTween"):
        self.color_pGDButtonEffect = 0
        if true:
            var shift = 0
            while ((shift <= 16)):
                var a = ((J.jushr(self.fromColor_pGDButtonEffect, shift)) & 255)
                var b = ((J.jushr(self.toColor_pGDButtonEffect, shift)) & 255)
                self.color_pGDButtonEffect = (self.color_pGDButtonEffect | J.jint(J.jd2i(Math.round_1((float(a) + (float(((((int(b - a) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * progress)))) << (shift & 31)))
                if jexc_pending[0] and JThrowable.pending != null: return
                shift = (((int(shift + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    rasterize_1(layer)
    if jexc_pending[0] and JThrowable.pending != null: return

func rasterize_1(layer):
    if (J.jlen(self.source_pGDButtonEffect) == 0):
        return
    var scale = J.s_endsWith_1(self.mode_pGDButtonEffect, "ButtonScaleTween")
    if jexc_pending[0] and JThrowable.pending != null: return
    self.drawWidth_pGDButtonEffect = Math.max_2(1, (J.jd2i(Math.round_1((float(self.width_pGDButtonEffect) * self.value_pGDButtonEffect))) if scale else layer.gdObject.width))
    if jexc_pending[0] and JThrowable.pending != null: return
    self.drawHeight_pGDButtonEffect = Math.max_2(1, (J.jd2i(Math.round_1((float(self.height_pGDButtonEffect) * self.value_pGDButtonEffect))) if scale else layer.gdObject.height))
    if jexc_pending[0] and JThrowable.pending != null: return
    var count = (((int(self.drawWidth_pGDButtonEffect * self.drawHeight_pGDButtonEffect) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (J.jlen(self.output_pGDButtonEffect) < count):
        self.output_pGDButtonEffect = J.jnewarray(count, 0)
    var grey = J.s_equals_1("BlackAndWhite", self.target_pGDButtonEffect)
    if jexc_pending[0] and JThrowable.pending != null: return
    var brightness = (self.value_pGDButtonEffect if J.s_endsWith_1(self.mode_pGDButtonEffect, "ButtonObjectEffectTween") else float(1))
    if jexc_pending[0] and JThrowable.pending != null: return
    var red = (float((float((((self.color_pGDButtonEffect >> (16 & 31)) & 255))) * brightness)) / 255.0)
    var green = (float((float((((self.color_pGDButtonEffect >> (8 & 31)) & 255))) * brightness)) / 255.0)
    var blue = (float((float(((self.color_pGDButtonEffect & 255))) * brightness)) / 255.0)
    if true:
        var y = 0
        while ((y < self.drawHeight_pGDButtonEffect)):
            var row = (((int((J.jdiv((((int(y * self.height_pGDButtonEffect) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.drawHeight_pGDButtonEffect)) * self.width_pGDButtonEffect) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            if true:
                var x = 0
                while ((x < self.drawWidth_pGDButtonEffect)):
                    var px = self.source_pGDButtonEffect[(((int(row + J.jdiv((((int(x * self.width_pGDButtonEffect) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.drawWidth_pGDButtonEffect)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var r = Math.min_2(255, J.jd2i(((float((((px >> (16 & 31)) & 255))) * red))))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var g = Math.min_2(255, J.jd2i(((float((((px >> (8 & 31)) & 255))) * green))))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var b = Math.min_2(255, J.jd2i(((float(((px & 255))) * blue))))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var rgb = ((((int((J.jdiv(((((int((((int((((int(r * 299) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(g * 587) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + (((int(b * 114) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 1000)) * 0x010101) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) if grey else ((J.jint(r << (16 & 31)) | J.jint(g << (8 & 31))) | b))
                    self.output_pGDButtonEffect[(((int((((int(y * self.drawWidth_pGDButtonEffect) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (((px & J.jint(0xff000000))) | rgb)
                    x = J.jint(x + 1)
            if jexc_pending[0] and JThrowable.pending != null: return
            y = J.jint(y + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN118781 = J.s_equals_1("Outline", self.target_pGDButtonEffect)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.outlined_pGDButtonEffect = jcN118781
    if jexc_pending[0] and JThrowable.pending != null: return
    if self.outlined_pGDButtonEffect:
        if (J.jlen(self.outline_pGDButtonEffect) != count):
            self.outline_pGDButtonEffect = J.jnewarray(count, 0)
        if true:
            var i = 0
            while ((i < count)):
                self.outline_pGDButtonEffect[i] = (((self.output_pGDButtonEffect[i] & J.jint(0xff000000))) | self.edge_pGDButtonEffect)
                i = J.jint(i + 1)

func paint_3(graphics, x, y):
    if (J.jlen(self.output_pGDButtonEffect) == 0):
        return false
    if self.outlined_pGDButtonEffect:
        if true:
            var step = 0
            while ((step < 16)):
                var dx = J.jd2i(Math.round_1((float(self.thickness_pGDButtonEffect) * Math.cos_1((float((float(step) * Math.PI_)) / 8.0)))))
                if jexc_pending[0] and JThrowable.pending != null: return false
                var dy = J.jd2i(Math.round_1((float(self.thickness_pGDButtonEffect) * Math.sin_1((float((float(step) * Math.PI_)) / 8.0)))))
                if jexc_pending[0] and JThrowable.pending != null: return false
                graphics.drawRGB_8(self.outline_pGDButtonEffect, 0, self.drawWidth_pGDButtonEffect, (((int(x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.drawWidth_pGDButtonEffect, self.drawHeight_pGDButtonEffect, true)
                if jexc_pending[0] and JThrowable.pending != null: return false
                step = J.jint(step + 1)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    graphics.drawRGB_8(self.output_pGDButtonEffect, 0, self.drawWidth_pGDButtonEffect, x, y, self.drawWidth_pGDButtonEffect, self.drawHeight_pGDButtonEffect, true)
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true

