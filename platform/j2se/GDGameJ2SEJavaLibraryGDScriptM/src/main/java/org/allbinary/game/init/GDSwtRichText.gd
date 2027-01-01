# Generated Code Do Not Modify
# package org.allbinary.game.init
class_name GDSwtRichText
extends GDRichText.Renderer

const jinterfaces_GDSwtRichText = " "
const jclassname_GDSwtRichText = "org.allbinary.game.init.GDSwtRichText"
var cache_pGDSwtRichText = null
static var CONTEXT = null
static func jget_CONTEXT():
    jclinit_GDSwtRichText()
    return CONTEXT
static func jset_CONTEXT(value):
    jclinit_GDSwtRichText()
    CONTEXT = value
    return value

static var jclinitstate_GDSwtRichText = false
static func jclinit_GDSwtRichText():
    if jclinitstate_GDSwtRichText:
        return
    jclinitstate_GDSwtRichText = true
    CONTEXT = FontRenderContext.new().jinit_FontRenderContext_3(AffineTransform.new().jinit_AffineTransform_0(), true, true)

func jfields_GDSwtRichText():
    self.cache_pGDSwtRichText = WeakHashMap.new().jinit_WeakHashMap_0()
    return self

func jinit_GDSwtRichText_0():
    jclinit_GDSwtRichText()
    super.jinit_Renderer_0()
    self.jfields_GDSwtRichText()
    return self

static func parse_3(source, base, spans):
    jclinit_GDSwtRichText()
    var stack = ArrayList.new().jinit_ArrayList_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var plain = StringBuilder.new().jinit_StringBuilder_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var current = Span.new().jinit_Span_1_GDRichText(base)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                i = J.jint(i + 1)
            if not (((i < J.s_length_0(source))) and not (jexc_pending[0] and JThrowable.pending != null)): break
            var ch = J.s_charAt_1(source, i)
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (base.markup and (ch == 91)):
                var end = J.s_indexOf_2(source, 93, (((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if (end > i):
                    var tag = J.s_substring_2(source, (((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), end)
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var jcN135467 = J.s_startsWith_1(tag, "/")
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var close = (jcN135467 and (not stack.isEmpty_0()))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    var next = (Span.new().jinit_Span_1_GDRichText(stack.get_1((((int(stack.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) if close else Span.new().jinit_Span_1_Span(current))
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if ((close or next.apply_1(tag))) and not (jexc_pending[0] and JThrowable.pending != null):
                        var jcN135723 = plain.length_0()
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        current.end = jcN135723
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        if (current.end > current.begin):
                            spans.add_1(current)
                            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        if close:
                            var jcN135898 = stack.size_0()
                            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                            stack.remove_1((((int(jcN135898 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        else:
                            stack.add_1(current)
                            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        current = next
                        var jcN135973 = plain.length_0()
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        current.begin = jcN135973
                        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                        i = end
                        continue
                    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if (ch != 13):
                plain.append_1(J.jcharstr(ch))
                if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
            if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN136184 = plain.length_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    current.end = jcN136184
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (current.end > current.begin):
        spans.add_1(current)
        if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(plain)

func paint_5_GDRichText_Graphics_GDGameLayer_int_int(style, graphics, layer, x, y):
    var content = layer.Text_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    var signature = Objects.hash_11(style.family, style.align, style.size, style.color, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction)
    if jexc_pending[0] and JThrowable.pending != null: return false
    var frame = self.cache_pGDSwtRichText.get_1(style)
    if jexc_pending[0] and JThrowable.pending != null: return false
    if ((((frame == null) or (frame.signature_pFrame != signature)) or (not J.d_equals_1(frame.source_pFrame, content)))) and not (jexc_pending[0] and JThrowable.pending != null):
        frame = Frame.new().jinit_Frame_3(style, content, signature)
        if jexc_pending[0] and JThrowable.pending != null: return false
        self.cache_pGDSwtRichText.put_2(style, frame)
        if jexc_pending[0] and JThrowable.pending != null: return false
        layer.setTextGeometry_2(frame.width_pFrame, frame.height_pFrame)
        if jexc_pending[0] and JThrowable.pending != null: return false
    elif jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    var alpha = Math.min_2(255, Math.max_2(0, J.jd2i(layer.gdObject.opacity)))
    if jexc_pending[0] and JThrowable.pending != null: return false
    if (alpha > 0):
        var pixels = null
        if (alpha == 255):
            pixels = frame.pixels_pFrame
        else:
            pixels = J.jnewarray(J.jlen(frame.pixels_pFrame), 0)
            if true:
                var i = 0
                while ((i < J.jlen(pixels))):
                    var rgba = frame.pixels_pFrame[i]
                    pixels[i] = ((J.jint((J.jdiv(((((int((J.jushr(rgba, 24)) * alpha) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 255)) << (24 & 31))) | ((rgba & 0xffffff)))
                    i = J.jint(i + 1)
        graphics.drawRGB_8(pixels, 0, frame.width_pFrame, x, y, frame.width_pFrame, frame.height_pFrame, true)
        if jexc_pending[0] and JThrowable.pending != null: return false
    if jexc_pending[0] and JThrowable.pending != null: return false
    return true
func paint_5(style, graphics, layer, x, y):
    return paint_5_GDRichText_Graphics_GDGameLayer_int_int(style, graphics, layer, x, y)
class Span extends JObject:
    const jinterfaces_Span = " "
    const jclassname_Span = "org.allbinary.game.init.Span"
    var begin = 0
    var end = 0
    var style = 0
    var size = 0
    var color = 0
    var outline = 0
    var shadow = 0
    var spacing = 0.0
    var family = null
    
    func jfields_Span():
        return self
    
    func jinit_Span_1_GDRichText(base):
        super.jinit_JObject_0()
        self.jfields_Span()
        self.size = base.size
        self.color = base.color
        self.outline = (base.outline if (base.outlineWidth > 0) else J.jint(-1))
        self.shadow = (base.shadowColor if base.shadow else J.jint(-1))
        self.family = base.family
        return self
    
    func jinit_Span_1_Span(source):
        super.jinit_JObject_0()
        self.jfields_Span()
        self.style = source.style
        self.size = source.size
        self.family = source.family
        self.color = source.color
        self.spacing = source.spacing
        self.outline = source.outline
        self.shadow = source.shadow
        return self
    
    static func color_1(value):
        var jsw0 = value.toLowerCase_1(Locale.ROOT)
        if jexc_pending[0] and JThrowable.pending != null: return 0
        var jfall0 = false
        while true:
            if jfall0 or jsw0 == "red":
                jfall0 = true
                return 0xff0000
            if jfall0 or jsw0 == "blue":
                jfall0 = true
                return 0x0000ff
            if jfall0 or jsw0 == "green":
                jfall0 = true
                return 0x008000
            if jfall0 or jsw0 == "yellow":
                jfall0 = true
                return 0xffff00
            if jfall0 or jsw0 == "white":
                jfall0 = true
                return 0xffffff
            if jfall0 or jsw0 == "black":
                jfall0 = true
                return 0
            if jfall0 or not (jsw0 in ["red", "blue", "green", "yellow", "white", "black"]):
                jfall0 = true
                return GDRichText.rgb_1(value)
            break
        if jexc_pending[0] and JThrowable.pending != null: return 0
    
    func apply_1(tag):
        var equal = J.s_indexOf_1(tag, 61)
        if jexc_pending[0] and JThrowable.pending != null: return false
        var token = (tag if (equal < 0) else J.s_substring_2(tag, 0, equal))
        if jexc_pending[0] and JThrowable.pending != null: return false
        var value = J.s_substring_1(tag, (((int(equal + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return false
        while true:
            var jsw1 = token
            var jfall1 = false
            while true:
                if jfall1 or jsw1 == "b":
                    jfall1 = true
                    self.style = (self.style | JFont.jget_BOLD())
                    break
                if jfall1 or jsw1 == "i":
                    jfall1 = true
                    self.style = (self.style | JFont.jget_ITALIC())
                    break
                if jfall1 or jsw1 == "color":
                    jfall1 = true
                    var jcN133445 = Span.color_1(value)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    self.color = jcN133445
                    if jexc_pending[0] and JThrowable.pending != null: break
                    break
                if jfall1 or jsw1 == "outline":
                    jfall1 = true
                    var jcN133511 = Span.color_1(value)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    self.outline = jcN133511
                    if jexc_pending[0] and JThrowable.pending != null: break
                    break
                if jfall1 or jsw1 == "shadow":
                    jfall1 = true
                    var jcN133577 = Span.color_1(value)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    self.shadow = jcN133577
                    if jexc_pending[0] and JThrowable.pending != null: break
                    break
                if jfall1 or jsw1 == "font":
                    jfall1 = true
                    var jcN133646 = J.s_equalsIgnoreCase_1("times", value)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    self.family = ("Serif" if jcN133646 else value)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    break
                if jfall1 or jsw1 == "size":
                    jfall1 = true
                    var jcN133763 = Integer.parseInt_1(value)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    self.size = Math.min_2(512, Math.max_2(1, jcN133763))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    break
                if jfall1 or jsw1 == "spacing":
                    jfall1 = true
                    var jcN133837 = Float.parseFloat_1(value)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jcN133833 = J.jtofloat(jcN133837 / J.jtofloat(Math.max_2(1, self.size)))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    self.spacing = jcN133833
                    if jexc_pending[0] and JThrowable.pending != null: break
                    break
                if jfall1 or not (jsw1 in ["b", "i", "color", "outline", "shadow", "font", "size", "spacing"]):
                    jfall1 = true
                    return false
                break
            if jexc_pending[0] and JThrowable.pending != null: break
            return true
            break
        if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IllegalArgumentException")):
            var invalid = JThrowable.take()
            return false
        if jexc_pending[0] and JThrowable.pending != null: return false
    
    func attribute_1(text):
        var font = JFont.new().jinit_JFont_3(self.family, self.style, self.size)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN134146 = font.getFamily_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        text.addAttribute_4(TextAttribute.FAMILY, jcN134146, self.begin, self.end)
        if jexc_pending[0] and JThrowable.pending != null: return
        text.addAttribute_4(TextAttribute.SIZE, J.jtofloat(self.size), self.begin, self.end)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN134303 = JColor.new().jinit_JColor_1(self.color)
        if jexc_pending[0] and JThrowable.pending != null: return
        text.addAttribute_4(TextAttribute.FOREGROUND, jcN134303, self.begin, self.end)
        if jexc_pending[0] and JThrowable.pending != null: return
        if font.isBold_0():
            text.addAttribute_4(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, self.begin, self.end)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if font.isItalic_0():
            text.addAttribute_4(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, self.begin, self.end)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        if (self.spacing != 0.0):
            text.addAttribute_4(TextAttribute.TRACKING, self.spacing, self.begin, self.end)
            if jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
class Line_ extends JObject:
    const jinterfaces_Line_ = " "
    const jclassname_Line_ = "org.allbinary.game.init.Line"
    var layout = null
    var start = 0
    var baseline = 0
    
    func jfields_Line_():
        return self
    
    func jinit_Line__3(layout, start, baseline):
        super.jinit_JObject_0()
        self.jfields_Line_()
        self.layout = layout
        self.start = start
        self.baseline = baseline
        return self
class Frame extends JObject:
    const jinterfaces_Frame = " "
    const jclassname_Frame = "org.allbinary.game.init.Frame"
    var source_pFrame = null
    var signature_pFrame = 0
    var width_pFrame = 0
    var height_pFrame = 0
    var pixels_pFrame = null
    
    func jfields_Frame():
        return self
    
    func jinit_Frame_3(style, source, signature):
        super.jinit_JObject_0()
        self.jfields_Frame()
        self.source_pFrame = source
        self.signature_pFrame = signature
        var spans = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var plain = GDSwtRichText.parse_3(source, style, spans)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN136805 = spans.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        style.drawnStyles = jcN136805
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN136857 = J.s_isEmpty_0(plain)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var text = AttributedString.new().jinit_AttributedString_1((" " if jcN136857 else plain))
        if jexc_pending[0] and JThrowable.pending != null: return self
        for span in J.jiterable(spans):
            span.attribute_1(text)
            if jexc_pending[0] and JThrowable.pending != null: return self
        if jexc_pending[0] and JThrowable.pending != null: return self
        if J.s_isEmpty_0(plain):
            var jcN137044 = JFont.new().jinit_JFont_3(style.family, JFont.jget_PLAIN(), style.size)
            if jexc_pending[0] and JThrowable.pending != null: return self
            text.addAttribute_2(TextAttribute.FONT, jcN137044)
            if jexc_pending[0] and JThrowable.pending != null: return self
        if jexc_pending[0] and JThrowable.pending != null: return self
        var lines = ArrayList.new().jinit_ArrayList_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN137203 = text.getIterator_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var measure = LineBreakMeasurer.new().jinit_LineBreakMeasurer_2(jcN137203, GDSwtRichText.jget_CONTEXT())
        if jexc_pending[0] and JThrowable.pending != null: return self
        var top = 2
        var widest = 1
        var widthLimit = (Math.min_2(style.wrap, 4096) if (style.wrap > 0) else 4096)
        if jexc_pending[0] and JThrowable.pending != null: return self
        while (((measure.getPosition_0() < J.s_length_0(plain)) and (top < 4096))) and not (jexc_pending[0] and JThrowable.pending != null):
            var first = measure.getPosition_0()
            if jexc_pending[0] and JThrowable.pending != null: return self
            if ((J.s_charAt_1(plain, first) == 10)) and not (jexc_pending[0] and JThrowable.pending != null):
                measure.setPosition_1((((int(first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return self
                top = (((int(top + style.size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                continue
            elif jexc_pending[0] and JThrowable.pending != null: return self
            if jexc_pending[0] and JThrowable.pending != null: return self
            var next = J.s_indexOf_2(plain, 10, first)
            if jexc_pending[0] and JThrowable.pending != null: return self
            var layout = measure.nextLayout_3(widthLimit, (J.s_length_0(plain) if (next < 0) else next), false)
            if jexc_pending[0] and JThrowable.pending != null: return self
            var jcN137792 = layout.getAscent_0()
            if jexc_pending[0] and JThrowable.pending != null: return self
            top = (((int(top + J.jd2i(Math.ceil_1(float(jcN137792)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return self
            var jcN137837 = Line_.new().jinit_Line__3(layout, first, top)
            if jexc_pending[0] and JThrowable.pending != null: return self
            lines.add_1(jcN137837)
            if jexc_pending[0] and JThrowable.pending != null: return self
            var jcN137939 = layout.getAdvance_0()
            if jexc_pending[0] and JThrowable.pending != null: return self
            widest = Math.max_2(widest, J.jd2i(Math.ceil_1(jcN137939)))
            if jexc_pending[0] and JThrowable.pending != null: return self
            var jcN138005 = layout.getDescent_0()
            if jexc_pending[0] and JThrowable.pending != null: return self
            var jcN138021 = layout.getLeading_0()
            if jexc_pending[0] and JThrowable.pending != null: return self
            top = (((int(top + J.jd2i(Math.ceil_1(float((((int(jcN138005 + jcN138021) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if jexc_pending[0] and JThrowable.pending != null: return self
            if ((next == measure.getPosition_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                measure.setPosition_1((((int(next + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if jexc_pending[0] and JThrowable.pending != null: return self
            elif jexc_pending[0] and JThrowable.pending != null: return self
            if jexc_pending[0] and JThrowable.pending != null: return self
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN138212 = lines.size_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        style.drawnLines = jcN138212
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.width_pFrame = Math.min_2(4104, (((int(((widthLimit if (style.wrap > 0) else widest)) + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.height_pFrame = Math.min_2(4104, (((int(top + 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if jexc_pending[0] and JThrowable.pending != null: return self
        var image = BufferedImage.new().jinit_BufferedImage_3(self.width_pFrame, self.height_pFrame, BufferedImage.TYPE_INT_ARGB)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var g = image.createGraphics_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        while true:
            g.setRenderingHint_2(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON)
            if jexc_pending[0] and JThrowable.pending != null: break
            g.setRenderingHint_2(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON)
            if jexc_pending[0] and JThrowable.pending != null: break
            for line in J.jiterable(lines):
                var layout = line.layout
                var spare = ((((int(self.width_pFrame - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - layout.getAdvance_0())
                if jexc_pending[0] and JThrowable.pending != null: break
                var jcN138834 = J.s_equals_1("center", style.align)
                if jexc_pending[0] and JThrowable.pending != null: break
                var x = J.jtofloat(2.0 + ((J.jtofloat(spare / 2.0) if jcN138834 else (spare if J.s_equals_1("right", style.align) else float(0)))))
                if jexc_pending[0] and JThrowable.pending != null: break
                var position = AffineTransform.getTranslateInstance_2(x, line.baseline)
                if jexc_pending[0] and JThrowable.pending != null: break
                for span in J.jiterable(spans):
                    if ((span.shadow < 0) and (span.outline < 0)):
                        continue
                    var start = Math.max_2(0, (((int(span.begin - line.start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jcN139223 = layout.getCharacterCount_0()
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var end = Math.min_2(jcN139223, (((int(span.end - line.start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if jexc_pending[0] and JThrowable.pending != null: break
                    if (start >= end):
                        continue
                    var glyphs = layout.getOutline_1(position)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var jcN139421 = layout.getLogicalHighlightShape_2(start, end)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    var selection = position.createTransformedShape_1(jcN139421)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    g.setClip_1(selection)
                    if jexc_pending[0] and JThrowable.pending != null: break
                    if (span.shadow >= 0):
                        var distance = (2 if style.markup else style.distance)
                        var angle = ((float(Math.PI_) / 4.0) if style.markup else Math.toRadians_1(style.direction))
                        if jexc_pending[0] and JThrowable.pending != null: break
                        var shadow = AffineTransform.getTranslateInstance_2((float(distance) * Math.cos_1(angle)), (float(distance) * Math.sin_1(angle)))
                        if jexc_pending[0] and JThrowable.pending != null: break
                        var jcN139871 = JColor.new().jinit_JColor_1(span.shadow)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        g.setColor_1(jcN139871)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        var jcN139925 = shadow.createTransformedShape_1(glyphs)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        g.fill_1(jcN139925)
                        if jexc_pending[0] and JThrowable.pending != null: break
                    if jexc_pending[0] and JThrowable.pending != null: break
                    if (span.outline >= 0):
                        var jcN140011 = JColor.new().jinit_JColor_1(span.outline)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        g.setColor_1(jcN140011)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        var jcN140065 = BasicStroke.new().jinit_BasicStroke_1(J.jtofloat(J.jtofloat(Math.max_2(1, style.outlineWidth)) * 2.0))
                        if jexc_pending[0] and JThrowable.pending != null: break
                        g.setStroke_1(jcN140065)
                        if jexc_pending[0] and JThrowable.pending != null: break
                        g.draw_1(glyphs)
                        if jexc_pending[0] and JThrowable.pending != null: break
                    if jexc_pending[0] and JThrowable.pending != null: break
                    g.setClip_1(null)
                    if jexc_pending[0] and JThrowable.pending != null: break
                if jexc_pending[0] and JThrowable.pending != null: break
                layout.draw_3(g, x, line.baseline)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            break
        if true:
            var jfxN138531 = JThrowable.take() if jexc_pending[0] else null
            g.dispose_0()
            if jexc_pending[0] and JThrowable.pending != null: return self
            if jfxN138531 != null: JThrowable.jraise(jfxN138531)
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN140369 = image.getRaster_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN140362 = jcN140369.getDataBuffer_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN140349 = (jcN140362).getData_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.pixels_pFrame = jcN140349
        if jexc_pending[0] and JThrowable.pending != null: return self
        return self

