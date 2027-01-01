# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDBitmapText
extends JObject

const jinterfaces_GDBitmapText = " "
const jclassname_GDBitmapText = "org.allbinary.game.layer.GDBitmapText"
var glyphs_pGDBitmapText = null
var lineHeight_pGDBitmapText = 0
var wrap_pGDBitmapText = 0
var atlasWidth_pGDBitmapText = 0
var scale_pGDBitmapText = 0.0
var atlas_pGDBitmapText = null
var pixels_pGDBitmapText = null
var mask_pGDBitmapText = null
var width_pGDBitmapText = 0
var height_pGDBitmapText = 0
var tint_pGDBitmapText = 0
var text_pGDBitmapText = ""
var recolor_pGDBitmapText = true
var outlined_pGDBitmapText = ""
var buttonThickness_pGDBitmapText = 0
var buttonColor_pGDBitmapText = 0
var buttonPixels_pGDBitmapText = null
static var EMPTY = null
static func jget_EMPTY():
    jclinit_GDBitmapText()
    return EMPTY
static func jset_EMPTY(value):
    jclinit_GDBitmapText()
    EMPTY = value
    return value

static var jclinitstate_GDBitmapText = false
static func jclinit_GDBitmapText():
    if jclinitstate_GDBitmapText:
        return
    jclinitstate_GDBitmapText = true
    EMPTY = GDBitmapText.new().jinit_GDBitmapText_0()

func jfields_GDBitmapText():
    self.glyphs_pGDBitmapText = HashMap.new().jinit_HashMap_0()
    self.atlas_pGDBitmapText = J.jnewarray(0, 0)
    self.pixels_pGDBitmapText = J.jnewarray(0, 0)
    self.mask_pGDBitmapText = J.jnewarray(0, 0)
    self.buttonPixels_pGDBitmapText = J.jnewarray(0, 0)
    return self

func buttonOutline_2(thickness, color):
    if J.jsame(self, GDBitmapText.EMPTY):
        return
    var edge = (GDRichText.rgb_1(color) if ((thickness > 0) and (not J.s_isEmpty_0(color))) else 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((self.buttonThickness_pGDBitmapText == thickness) and (self.buttonColor_pGDBitmapText == edge)):
        return
    self.buttonThickness_pGDBitmapText = thickness
    self.buttonColor_pGDBitmapText = edge
    self.recolor_pGDBitmapText = true

func jinit_GDBitmapText_0():
    jclinit_GDBitmapText()
    super.jinit_JObject_0()
    self.jfields_GDBitmapText()
    pass
    return self

func jinit_GDBitmapText_6(asset, metrics, scale, wrap, tint, initial):
    jclinit_GDBitmapText()
    super.jinit_JObject_0()
    self.jfields_GDBitmapText()
    var image = GDWorldImage.load_1(asset)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN84668 = image.getWidth_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.atlasWidth_pGDBitmapText = jcN84668
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN84731 = image.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.atlas_pGDBitmapText = J.jnewarray((((int(self.atlasWidth_pGDBitmapText * jcN84731) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN84818 = image.getHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    image.getRGB_7(self.atlas_pGDBitmapText, 0, self.atlasWidth_pGDBitmapText, 0, 0, self.atlasWidth_pGDBitmapText, jcN84818)
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.scale_pGDBitmapText = scale
    self.wrap_pGDBitmapText = wrap
    self.tint_pGDBitmapText = tint
    var fields = J.s_split_1(metrics, ",")
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85001 = Integer.parseInt_1(fields[0])
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.lineHeight_pGDBitmapText = jcN85001
    if jexc_pending[0] and JThrowable.pending != null: return self
    if true:
        var i = 1
        while (((((int(i + 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < J.jlen(fields))):
            var glyph = J.jnewarray(7, 0)
            if true:
                var k = 0
                while ((k < 7)):
                    var jcN85135 = Integer.parseInt_1(fields[(((int((((int(i + k) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)])
                    if jexc_pending[0] and JThrowable.pending != null: return self
                    glyph[k] = jcN85135
                    if jexc_pending[0] and JThrowable.pending != null: return self
                    k = J.jint(k + 1)
            if jexc_pending[0] and JThrowable.pending != null: return self
            var jcN85283 = Integer.parseInt_1(fields[i])
            if jexc_pending[0] and JThrowable.pending != null: return self
            self.glyphs_pGDBitmapText.put_2(jcN85283, glyph)
            if jexc_pending[0] and JThrowable.pending != null: return self
            i = (((int(i + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var value = StringBuilder.new().jinit_StringBuilder_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    if ((not J.s_isEmpty_0(initial))) and not (jexc_pending[0] and JThrowable.pending != null):
        for code in J.jiterable(J.s_split_1(initial, ",")):
            var jcN85526 = Integer.parseInt_1(code)
            if jexc_pending[0] and JThrowable.pending != null: return self
            value.append_1(J.jcharstr(J.jchar(jcN85526)))
            if jexc_pending[0] and JThrowable.pending != null: return self
        if jexc_pending[0] and JThrowable.pending != null: return self
    elif jexc_pending[0] and JThrowable.pending != null: return self
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN85635 = J.d_toString_0(value)
    if jexc_pending[0] and JThrowable.pending != null: return self
    setText_1(jcN85635)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func text_0():
    return self.text_pGDBitmapText

func tint_0():
    return self.tint_pGDBitmapText

func width_0():
    return self.width_pGDBitmapText

func height_0():
    return self.height_pGDBitmapText

func setTint_1(color):
    if (not J.jsame(self, GDBitmapText.EMPTY) and (self.tint_pGDBitmapText != color)):
        self.tint_pGDBitmapText = color
        self.recolor_pGDBitmapText = true

func wordWidth_1(start):
    var length = 0
    if true:
        var i = start
        while (((i < J.s_length_0(self.text_pGDBitmapText)) and (not Character.isWhitespace_1(J.s_charAt_1(self.text_pGDBitmapText, i))))) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN86230 = J.s_charAt_1(self.text_pGDBitmapText, i)
            if jexc_pending[0] and JThrowable.pending != null: return 0
            var glyph = self.glyphs_pGDBitmapText.get_1(J.jd2i(jcN86230))
            if jexc_pending[0] and JThrowable.pending != null: return 0
            if (glyph != null):
                length = (((int(length + glyph[6]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            i = J.jint(i + 1)
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return length

func colorGlyphs_2(symbols, rgb):
    self.outlined_pGDBitmapText = (symbols if (((rgb & 0xffffff)) == 0xffffff) else "")
    if true:
        var i = 0
        var jfor3 = true
        while true:
            if jfor3:
                jfor3 = false
            else:
                i = J.jint(i + 1)
            if not (((i < J.s_length_0(symbols))) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var jcN86664 = J.s_charAt_1(symbols, i)
            if jexc_pending[0] and JThrowable.pending != null: return
            var glyph = self.glyphs_pGDBitmapText.get_1(J.jd2i(jcN86664))
            if jexc_pending[0] and JThrowable.pending != null: return
            if (glyph == null):
                continue
            if true:
                var y = 0
                while ((y < glyph[3])):
                    var start = (((int((((int(((((int(glyph[1] + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.atlasWidth_pGDBitmapText) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + glyph[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if true:
                        var x = 0
                        while ((x < glyph[2])):
                            self.atlas_pGDBitmapText[(((int(start + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = (((self.atlas_pGDBitmapText[(((int(start + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] & J.jint(0xff000000))) | ((rgb & 0xffffff)))
                            x = J.jint(x + 1)
                    y = J.jint(y + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func setText_1(value):
    if ((J.jsame(self, GDBitmapText.EMPTY) or J.s_equals_1(self.text_pGDBitmapText, value))) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    self.text_pGDBitmapText = value
    var maxWidth = 0
    if true:
        var pass_ = 0
        while ((pass_ < 2)):
            var x = 0
            var y = 0
            if true:
                var i = 0
                var jfor7 = true
                while true:
                    if jfor7:
                        jfor7 = false
                    else:
                        i = J.jint(i + 1)
                    if not (((i < J.s_length_0(value))) and not (jexc_pending[0] and JThrowable.pending != null)): break
                    var letter = J.s_charAt_1(value, i)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if (letter == 10):
                        x = 0
                        y = (((int(y + self.lineHeight_pGDBitmapText) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        continue
                    var glyph = self.glyphs_pGDBitmapText.get_1(J.jd2i(letter))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if (glyph == null):
                        continue
                    if ((((((self.wrap_pGDBitmapText > 0) and (x > 0)) and (i > 0)) and Character.isWhitespace_1(J.s_charAt_1(value, (((int(i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and ((float(((((int(x + wordWidth_1(i)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * self.scale_pGDBitmapText) > float(self.wrap_pGDBitmapText)))) and not (jexc_pending[0] and JThrowable.pending != null):
                        x = 0
                        y = (((int(y + self.lineHeight_pGDBitmapText) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    elif jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if (pass_ == 1):
                        if ((J.s_indexOf_1(self.outlined_pGDBitmapText, letter) >= 0)) and not (jexc_pending[0] and JThrowable.pending != null):
                            outline_3(glyph, (((int(x + glyph[4]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + glyph[5]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                            if jexc_pending[0] and JThrowable.pending != null: return
                        elif jexc_pending[0] and JThrowable.pending != null: return
                        if jexc_pending[0] and JThrowable.pending != null: return
                        drawGlyph_3(glyph, (((int(x + glyph[4]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + glyph[5]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return
                    if jexc_pending[0] and JThrowable.pending != null: return
                    maxWidth = Math.max_2(maxWidth, (((int((((int(x + glyph[4]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + glyph[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: return
                    x = (((int(x + glyph[6]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return
            if (pass_ == 0):
                self.width_pGDBitmapText = Math.max_2(1, J.jd2i(Math.ceil_1((float(maxWidth) * self.scale_pGDBitmapText))))
                if jexc_pending[0] and JThrowable.pending != null: return
                self.height_pGDBitmapText = Math.max_2(1, J.jd2i(Math.ceil_1((float(((((int(y + self.lineHeight_pGDBitmapText) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * self.scale_pGDBitmapText))))
                if jexc_pending[0] and JThrowable.pending != null: return
                self.mask_pGDBitmapText = J.jnewarray((((int(self.width_pGDBitmapText * self.height_pGDBitmapText) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
                self.pixels_pGDBitmapText = J.jnewarray(J.jlen(self.mask_pGDBitmapText), 0)
            if jexc_pending[0] and JThrowable.pending != null: return
            pass_ = J.jint(pass_ + 1)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.recolor_pGDBitmapText = true

func drawGlyph_3(glyph, dx, dy):
    var left = J.jd2i(Math.round_1((float(dx) * self.scale_pGDBitmapText)))
    if jexc_pending[0] and JThrowable.pending != null: return
    var top = J.jd2i(Math.round_1((float(dy) * self.scale_pGDBitmapText)))
    if jexc_pending[0] and JThrowable.pending != null: return
    if true:
        var y = 0
        var jfor8 = true
        while true:
            if jfor8:
                jfor8 = false
            else:
                y = J.jint(y + 1)
            if not ((((float(y) < (float(glyph[3]) * self.scale_pGDBitmapText)) and ((((int(top + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < self.height_pGDBitmapText)))): break
            if ((((int(top + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0):
                continue
            if true:
                var x = 0
                var jfor9 = true
                while true:
                    if jfor9:
                        jfor9 = false
                    else:
                        x = J.jint(x + 1)
                    if not ((((float(x) < (float(glyph[2]) * self.scale_pGDBitmapText)) and ((((int(left + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < self.width_pGDBitmapText)))): break
                    if ((((int(left + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0):
                        continue
                    var jrN89220 = glyph[1]
                    var jcN89242 = (float(float(y)) / self.scale_pGDBitmapText)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jrN89198 = self.atlas_pGDBitmapText[(((int((((int((((int(((((int(jrN89220 + J.jd2i((jcN89242))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.atlasWidth_pGDBitmapText) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + glyph[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jd2i(((float(float(x)) / self.scale_pGDBitmapText)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                    var pixel = jrN89198
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if ((J.jushr(pixel, 24)) != 0):
                        self.mask_pGDBitmapText[(((int((((int((((int(((((int(top + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.width_pGDBitmapText) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = pixel
            if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func outline_3(glyph, dx, dy):
    var left = J.jd2i(((float(dx) * self.scale_pGDBitmapText)))
    var top = J.jd2i(((float(dy) * self.scale_pGDBitmapText)))
    if true:
        var y = 0
        while ((float(y) < (float(glyph[3]) * self.scale_pGDBitmapText))):
            if true:
                var x = 0
                var jfor11 = true
                while true:
                    if jfor11:
                        jfor11 = false
                    else:
                        x = J.jint(x + 1)
                    if not (((float(x) < (float(glyph[2]) * self.scale_pGDBitmapText)))): break
                    var jrN90049 = glyph[1]
                    var jcN90071 = (float(float(y)) / self.scale_pGDBitmapText)
                    if jexc_pending[0] and JThrowable.pending != null: return
                    var jrN90027 = self.atlas_pGDBitmapText[(((int((((int((((int(((((int(jrN90049 + J.jd2i((jcN90071))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * self.atlasWidth_pGDBitmapText) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + glyph[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + J.jd2i(((float(float(x)) / self.scale_pGDBitmapText)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                    var pixel = jrN90027
                    if jexc_pending[0] and JThrowable.pending != null: return
                    if ((J.jushr(pixel, 24)) < 128):
                        continue
                    if true:
                        var row = Math.max_2(0, (((int((((int(top + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if jexc_pending[0] and JThrowable.pending != null: return
                        while ((row <= Math.min_2((((int(self.height_pGDBitmapText - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(top + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                            if true:
                                var col = Math.max_2(0, (((int((((int(left + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                                if jexc_pending[0] and JThrowable.pending != null: return
                                while ((col <= Math.min_2((((int(self.width_pGDBitmapText - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(left + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and not (jexc_pending[0] and JThrowable.pending != null):
                                    var index = (((int((((int(row * self.width_pGDBitmapText) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                                    if (self.mask_pGDBitmapText[index] == 0):
                                        self.mask_pGDBitmapText[index] = J.jint(0xff202020)
                                    col = J.jint(col + 1)
                            if jexc_pending[0] and JThrowable.pending != null: return
                            row = J.jint(row + 1)
                    if jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
            y = J.jint(y + 1)
    if jexc_pending[0] and JThrowable.pending != null: return

func paint_3(graphics, x, y):
    if (J.jlen(self.pixels_pGDBitmapText) == 0):
        return
    if self.recolor_pGDBitmapText:
        if ((self.buttonThickness_pGDBitmapText > 0) and (J.jlen(self.buttonPixels_pGDBitmapText) != J.jlen(self.mask_pGDBitmapText))):
            self.buttonPixels_pGDBitmapText = J.jnewarray(J.jlen(self.mask_pGDBitmapText), 0)
        if true:
            var i = 0
            while ((i < J.jlen(self.mask_pGDBitmapText))):
                var pixel = self.mask_pGDBitmapText[i]
                if (self.buttonThickness_pGDBitmapText > 0):
                    self.buttonPixels_pGDBitmapText[i] = (((pixel & J.jint(0xff000000))) | ((self.buttonColor_pGDBitmapText & 0xffffff)))
                var red = J.jdiv((((int((((J.jushr(pixel, 16)) & 255)) * (((J.jushr(self.tint_pGDBitmapText, 16)) & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)
                var green = J.jdiv((((int((((J.jushr(pixel, 8)) & 255)) * (((J.jushr(self.tint_pGDBitmapText, 8)) & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)
                var blue = J.jdiv((((int(((pixel & 255)) * ((self.tint_pGDBitmapText & 255))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 255)
                self.pixels_pGDBitmapText[i] = (((((pixel & J.jint(0xff000000))) | (J.jint(red << (16 & 31)))) | (J.jint(green << (8 & 31)))) | blue)
                i = J.jint(i + 1)
        self.recolor_pGDBitmapText = false
    if (self.buttonThickness_pGDBitmapText > 0):
        if true:
            var step = 0
            while ((step < 16)):
                var dx = J.jd2i(Math.round_1((float(self.buttonThickness_pGDBitmapText) * Math.cos_1((float((float(step) * Math.PI_)) / 8.0)))))
                if jexc_pending[0] and JThrowable.pending != null: return
                var dy = J.jd2i(Math.round_1((float(self.buttonThickness_pGDBitmapText) * Math.sin_1((float((float(step) * Math.PI_)) / 8.0)))))
                if jexc_pending[0] and JThrowable.pending != null: return
                graphics.drawRGB_8(self.buttonPixels_pGDBitmapText, 0, self.width_pGDBitmapText, (((int(x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.width_pGDBitmapText, self.height_pGDBitmapText, true)
                if jexc_pending[0] and JThrowable.pending != null: return
                step = J.jint(step + 1)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.drawRGB_8(self.pixels_pGDBitmapText, 0, self.width_pGDBitmapText, x, y, self.width_pGDBitmapText, self.height_pGDBitmapText, true)
    if jexc_pending[0] and JThrowable.pending != null: return

