# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDRecolorizer
extends JObject

const jinterfaces_GDRecolorizer = " "
const jclassname_GDRecolorizer = "org.allbinary.game.canvas.GDRecolorizer"
var rules_pGDRecolorizer = null
var sources_pGDRecolorizer = null
var rendered_pGDRecolorizer = null
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDRecolorizer()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDRecolorizer()
    EMPTY = value
    return value

static var jclinitstate_GDRecolorizer = false
static func jclinit_GDRecolorizer():
    if jclinitstate_GDRecolorizer:
        return
    jclinitstate_GDRecolorizer = true
    EMPTY = GDRecolorizer.new().jinit_GDRecolorizer_0()

func jfields_GDRecolorizer():
    self.rendered_pGDRecolorizer = HashMap.new().jinit_HashMap_0()
    return self

func jinit_GDRecolorizer_0():
    jclinit_GDRecolorizer()
    super.jinit_JObject_0()
    self.jfields_GDRecolorizer()
    self.rules_pGDRecolorizer = J.jnewarray(0, null)
    self.sources_pGDRecolorizer = J.jnewarray2(0, 0, null)
    return self

func jinit_GDRecolorizer_3(previous, sources, rule):
    jclinit_GDRecolorizer()
    super.jinit_JObject_0()
    self.jfields_GDRecolorizer()
    self.sources_pGDRecolorizer = sources
    self.rules_pGDRecolorizer = J.jnewarray((((int(J.jlen(previous.rules_pGDRecolorizer) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
    System.arraycopy_5(previous.rules_pGDRecolorizer, 0, self.rules_pGDRecolorizer, 0, J.jlen(previous.rules_pGDRecolorizer))
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.rules_pGDRecolorizer[J.jlen(previous.rules_pGDRecolorizer)] = rule
    return self

static func apply_2(pixels, rules):
    jclinit_GDRecolorizer()
    var pixel = Hsl.new().jinit_Hsl_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var i = 0
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                i = J.jint(i + 1)
            if not (((i < J.jlen(pixels)))): break
            var color = pixels[i]
            if ((J.jushr(color, 24)) == 0):
                continue
            pixel.set_1(color)
            if jexc_pending[0] and JThrowable.pending != null: return
            if true:
                var j = (((int(J.jlen(rules) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                while ((j >= 0)):
                    if rules[j].matches_1(pixel):
                        var jcN124380 = rules[j].rgb_1(pixel)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        pixels[i] = (((color & J.jint(0xff000000))) | jcN124380)
                        if jexc_pending[0] and JThrowable.pending != null: return
                        break
                    if jexc_pending[0] and JThrowable.pending != null: return
                    j = J.jint(j - 1)
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func frame_2(animation, frame):
    var frames = self.sources_pGDRecolorizer[Math.max_2(0, Math.min_2(animation, (((int(J.jlen(self.sources_pGDRecolorizer) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))]
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var source = frames[Math.floorMod_2(frame, J.jlen(frames))]
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if ((not self.rendered_pGDRecolorizer.containsKey_1(source))) and not (jexc_pending[0] and JThrowable.pending != null):
        var image = source.getSource_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var width = image.getWidth_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var height = image.getHeight_0()
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var pixels = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        image.getRGB_7(pixels, 0, width, 0, 0, width, height)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        GDRecolorizer.apply_2(pixels, self.rules_pGDRecolorizer)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        var mapped = GDWorldImage.new().jinit_GDWorldImage_1_Image(image)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        mapped.setFrame_1(pixels)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
        self.rendered_pGDRecolorizer.put_2(source, mapped)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return self.rendered_pGDRecolorizer.get_1(source)
class Hsl extends JObject:
    const jinterfaces_Hsl = " "
    const jclassname_Hsl = "org.allbinary.game.canvas.Hsl"
    var hue = 0.0
    var saturation = 0.0
    var lightness = 0.0
    
    func jfields_Hsl():
        return self
    
    func jinit_Hsl_1(color):
        super.jinit_JObject_0()
        self.jfields_Hsl()
        set_1(color)
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
    
    func set_1(color):
        var r = (float(float((((color >> (16 & 31)) & 255)))) / 255.0)
        var g = (float(float((((color >> (8 & 31)) & 255)))) / 255.0)
        var b = (float(float(((color & 255)))) / 255.0)
        var high = Math.max_2(r, Math.max_2(g, b))
        if jexc_pending[0] and JThrowable.pending != null: return
        var low = Math.min_2(r, Math.min_2(g, b))
        if jexc_pending[0] and JThrowable.pending != null: return
        var range = (high - low)
        self.lightness = (float(((high + low))) / 2.0)
        if (range == 0.0):
            self.hue = 0.0
            self.saturation = 0.0
        else:
            var jcN121723 = (float(range) / ((((2.0 - high) - low) if (self.lightness > 0.5) else (high + low))))
            if jexc_pending[0] and JThrowable.pending != null: return
            self.saturation = jcN121723
            if jexc_pending[0] and JThrowable.pending != null: return
            if (high == r):
                var jcN122041 = (float(((g - b))) / range)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.hue = (jcN122041 + float(((6 if (g < b) else 0))))
                if jexc_pending[0] and JThrowable.pending != null: return
            elif (high == g):
                var jcN121966 = (float(((b - r))) / range)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.hue = (jcN121966 + 2.0)
                if jexc_pending[0] and JThrowable.pending != null: return
            else:
                var jcN121892 = (float(((r - g))) / range)
                if jexc_pending[0] and JThrowable.pending != null: return
                self.hue = (jcN121892 + 4.0)
                if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            self.hue = (float(self.hue) / 6.0)
        if jexc_pending[0] and JThrowable.pending != null: return
class Rule extends JObject:
    const jinterfaces_Rule = " "
    const jclassname_Rule = "org.allbinary.game.canvas.Rule"
    var from_pRule = null
    var to_pRule = null
    var hueScope_pRule = 0.0
    var saturationScope_pRule = 0.0
    var lightnessScope_pRule = 0.0
    
    func jfields_Rule():
        return self
    
    func jinit_Rule_5(from, to, hue, saturation, lightness):
        super.jinit_JObject_0()
        self.jfields_Rule()
        var jcN122444 = Hsl.new().jinit_Hsl_1(from)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.from_pRule = jcN122444
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN122487 = Hsl.new().jinit_Hsl_1(to)
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.to_pRule = jcN122487
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.hueScope_pRule = Math.max_2(0, (float(hue) / 360.0))
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.saturationScope_pRule = Math.max_2(0, (float(saturation) / 100.0))
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.lightnessScope_pRule = Math.max_2(0, (float(lightness) / 100.0))
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self
    
    static func clamp_1(value):
        return Math.max_2(0, Math.min_2(1, value))
    
    static func wrap_1(value):
        return (value - Math.floor_1(value))
    
    func matches_1(pixel):
        var difference = (Rule.wrap_1(((pixel.hue - self.from_pRule.hue) + 0.5)) - 0.5)
        if jexc_pending[0] and JThrowable.pending != null: return false
        return (((((self.hueScope_pRule >= 0.5) or (Math.abs_1(difference) <= self.hueScope_pRule))) and (Math.abs_1((pixel.saturation - self.from_pRule.saturation)) <= self.saturationScope_pRule)) and (Math.abs_1((pixel.lightness - self.from_pRule.lightness)) <= self.lightnessScope_pRule))
    
    func rgb_1(pixel):
        var hue = (360 * ((self.to_pRule.hue if (pixel.saturation == 0.0) else Rule.wrap_1(((pixel.hue - self.from_pRule.hue) + self.to_pRule.hue)))))
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var saturation = (self.to_pRule.saturation if (pixel.lightness > 0.999) else Rule.clamp_1(((pixel.saturation + self.to_pRule.saturation) - self.from_pRule.saturation)))
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var lightness = Rule.clamp_1(((pixel.lightness + self.to_pRule.lightness) - self.from_pRule.lightness))
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN123870 = GDInstructionOperands.channel_4(hue, saturation, lightness, 0)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jcN123926 = GDInstructionOperands.channel_4(hue, saturation, lightness, 8)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        return ((J.jint(jcN123870 << (16 & 31)) | J.jint(jcN123926 << (8 & 31))) | GDInstructionOperands.channel_4(hue, saturation, lightness, 4))

