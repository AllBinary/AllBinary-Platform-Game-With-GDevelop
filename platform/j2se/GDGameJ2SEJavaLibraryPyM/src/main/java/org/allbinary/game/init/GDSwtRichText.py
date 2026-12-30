# Generated Code Do Not Modify
# package org.allbinary.game.init

from __future__ import annotations

import math
from java.lang.JavaRuntimeStatic import java_equals
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from java.lang.JavaRuntimeStatic import java_fmax, java_fmin
from java.lang.JavaRuntimeStatic import JavaSwitchBreak, JAVA_SWITCH_BREAK
from java.lang.StringBuffer import StringBuilder
from java.lang.JavaRuntimeStatic import lazy_static


# Lay out styled labels into transparent pixels for the existing game graphics surface. 
@java_inherited_overloads
class GDSwtRichText(GDRichText.Renderer):
    CONTEXT: FontRenderContext = None
    class Span:

        def _init_fields(self) -> None:
            if "begin" not in vars(self): self.begin: int = 0
            if "end" not in vars(self): self.end: int = 0
            if "style" not in vars(self): self.style: int = 0
            if "size" not in vars(self): self.size: int = 0
            if "color_field" not in vars(self): self.color_field: int = 0
            if "outline" not in vars(self): self.outline: int = 0
            if "shadow" not in vars(self): self.shadow: int = 0
            if "spacing" not in vars(self): self.spacing: float = 0.0
            if "family" not in vars(self): self.family: str = None

        def __init__(self, *args) -> None:
            if len(args) == 1:
                __class__.__jconstructor1(self, *args)

        def __jconstructor1(self, *args) -> None:
            if True and (args[0] is None or any(base.__name__ == "GDRichText" for base in type(args[0]).__mro__)):
                __class__._constructor1_1(self, *args)
            else:
                __class__._constructor1_2(self, *args)
        

        def _constructor1_1(self, base: GDRichText) -> None:
            from org.allbinary.game.layer.GDRichText import GDRichText
            __class__._init_fields(self)
            self.size = base.size
            self.color_field = base.color
            self.outline = (base.outline if base.outlineWidth > 0 else -1)
            self.shadow = (base.shadowColor if base.shadow else -1)
            self.family = base.family
        

        def _constructor1_2(self, source: Span) -> None:
            __class__._init_fields(self)
            self.style = source.style
            self.size = source.size
            self.family = source.family
            self.color_field = source.color_field
            self.spacing = source.spacing
            self.outline = source.outline
            self.shadow = source.shadow
        

        @staticmethod
        def color(value: str) -> int:
            from java.util.Locale import Locale
            from org.allbinary.game.layer.GDRichText import GDRichText
            switch_value = value.lower()
            if switch_value in ("red",):
                    return 0xff0000
            elif switch_value in ("blue",):
                    return 0x0000ff
            elif switch_value in ("green",):
                    return 0x008000
            elif switch_value in ("yellow",):
                    return 0xffff00
            elif switch_value in ("white",):
                    return 0xffffff
            elif switch_value in ("black",):
                    return 0
            else:
                    return GDRichText.rgb(value)
        

        def apply(self, tag: str) -> bool:
            equal: int = tag.find('=')
            token: str = (tag if equal < 0 else java_substring(tag, 0, equal))
            value: str = java_substring(tag, (_jw if (_jw := equal + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            try:
                switch_value = token
                try:
                    if switch_value in ("b",):
                            self.style |= Font.BOLD
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("i",):
                            self.style |= Font.ITALIC
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("color",):
                            self.color_field = GDSwtRichText.Span.color(value)
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("outline",):
                            self.outline = GDSwtRichText.Span.color(value)
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("shadow",):
                            self.shadow = GDSwtRichText.Span.color(value)
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("font",):
                            self.family = ("Serif" if ("times".lower() == str(value).lower()) else value)
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("size",):
                            self.size = min(512, max(1, java_parse_int(value, 10)))
                            raise JAVA_SWITCH_BREAK
                    elif switch_value in ("spacing",):
                            self.spacing = java_fdiv(float(value), float(max(1, self.size)))
                            raise JAVA_SWITCH_BREAK
                    else:
                            return False
                except JavaSwitchBreak:
                    pass
                return True
            except ValueError as invalid:
                return False
        

        def attribute(self, text: AttributedString) -> None:
            font: Font = Font(self.family, self.style, self.size)
            text.addAttribute(TextAttribute.FAMILY, font.getFamily(), self.begin, self.end)
            text.addAttribute(TextAttribute.SIZE, float(self.size), self.begin, self.end)
            text.addAttribute(TextAttribute.FOREGROUND, Color(self.color_field), self.begin, self.end)
            if java_predicate(font, "isBold"):
                text.addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, self.begin, self.end)
            if java_predicate(font, "isItalic"):
                text.addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, self.begin, self.end)
            if self.spacing != 0.0:
                text.addAttribute(TextAttribute.TRACKING, self.spacing, self.begin, self.end)
    class Line:

        def _init_fields(self) -> None:
            if "layout" not in vars(self): self.layout: TextLayout = None
            if "start" not in vars(self): self.start: int = 0
            if "baseline" not in vars(self): self.baseline: int = 0
        

        def __init__(self, layout: TextLayout, start: int, baseline: int) -> None:
            __class__._init_fields(self)
            self.layout = layout
            self.start = start
            self.baseline = baseline
    class Frame:

        def _init_fields(self) -> None:
            if "source" not in vars(self): self.source: str = None
            if "signature" not in vars(self): self.signature: int = 0
            if "width" not in vars(self): self.width: int = 0
            if "height" not in vars(self): self.height: int = 0
            if "pixels" not in vars(self): self.pixels: list[int] = None
        

        def __init__(self, style: GDRichText, source: str, signature: int) -> None:
            from java.util.ArrayList import ArrayList
            from org.allbinary.game.layer.GDRichText import GDRichText
            __class__._init_fields(self)
            self.source = source
            self.signature = signature
            spans: ArrayList[Span] = ArrayList()
            plain: str = GDSwtRichText.parse(source, style, spans)
            style.drawnStyles = spans.size()
            text: AttributedString = AttributedString((" " if java_predicate(plain, "isEmpty") else plain))
            for span in spans:
                span.attribute(text)
            if java_predicate(plain, "isEmpty"):
                text.addAttribute(TextAttribute.FONT, Font(style.family, Font.PLAIN, style.size))
            lines: ArrayList[Line] = ArrayList()
            measure: LineBreakMeasurer = LineBreakMeasurer(text.getIterator(), GDSwtRichText.CONTEXT)
            top: int = 2
            widest: int = 1
            widthLimit: int = (min(style.wrap, 4096) if style.wrap > 0 else 4096)
            while measure.getPosition() < len(plain) and top < 4096:
                first: int = measure.getPosition()
                if plain[first] == '\n':
                    measure.setPosition((_jw if (_jw := first + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    top += style.size
                    continue
                next: int = java_index_of(plain, '\n', first)
                layout: TextLayout = measure.nextLayout(widthLimit, (len(plain) if next < 0 else next), False)
                top = (_jw if (_jw := top + java_d2i(math.ceil(layout.getAscent()))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                lines.add(GDSwtRichText.Line(layout, first, top))
                widest = max(widest, java_d2i(math.ceil(layout.getAdvance())))
                top = (_jw if (_jw := top + java_d2i(math.ceil(layout.getDescent() + layout.getLeading()))) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if next == measure.getPosition():
                    measure.setPosition((_jw if (_jw := next + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            style.drawnLines = lines.size()
            self.width = min(4104, (_jw if (_jw := ((widthLimit if style.wrap > 0 else widest)) + 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            self.height = min(4104, (_jw if (_jw := top + 6) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            image: BufferedImage = BufferedImage(self.width, self.height, BufferedImage.TYPE_INT_ARGB)
            g: Graphics2D = image.createGraphics()
            try:
                g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON)
                g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON)
                for line in lines:
                    layout: TextLayout = line.layout
                    spare: float = (_jw if (_jw := self.width - 8) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - layout.getAdvance()
                    x: float = 2.0 + ((spare / 2.0 if java_equals("center", style.align) else (spare if java_equals("right", style.align) else 0)))
                    position: AffineTransform = AffineTransform.getTranslateInstance(x, line.baseline)
                    for span in spans:
                        if span.shadow < 0 and span.outline < 0:
                            continue
                        start: int = max(0, (_jw if (_jw := span.begin - line.start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        end: int = min(layout.getCharacterCount(), (_jw if (_jw := span.end - line.start) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if start >= end:
                            continue
                        glyphs: Shape = layout.getOutline(position)
                        selection: Shape = position.createTransformedShape(layout.getLogicalHighlightShape(start, end))
                        g.setClip(selection)
                        if span.shadow >= 0:
                            distance: int = (2 if style.markup else style.distance)
                            angle: float = (java_divide(math.pi, 4) if style.markup else math.radians(style.direction))
                            shadow: AffineTransform = AffineTransform.getTranslateInstance(float(distance) * math.cos(angle), float(distance) * math.sin(angle))
                            g.setColor(Color(span.shadow))
                            g.fill(shadow.createTransformedShape(glyphs))
                        if span.outline >= 0:
                            g.setColor(Color(span.outline))
                            g.setStroke(BasicStroke(max(1, style.outlineWidth) * 2.0))
                            g.draw(glyphs)
                        g.setClip(None)
                    layout.draw(g, x, line.baseline)
            finally:
                g.dispose()
            self.pixels = (image.getRaster().getDataBuffer()).getData()
    def _java_defaults(self):
        vars(self).setdefault("cache", None)

    def _init_fields(self) -> None:
        from java.util.WeakHashMap import WeakHashMap
        self.cache: WeakHashMap[GDRichText, Frame] = WeakHashMap()

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    @staticmethod
    def parse(source: str, base: GDRichText, spans: ArrayList[Span]) -> str:
        from java.util.ArrayList import ArrayList
        from org.allbinary.game.layer.GDRichText import GDRichText
        stack: ArrayList[Span] = ArrayList()
        plain: StringBuilder = StringBuilder()
        current: Span = GDSwtRichText.Span(base)
        i = 0
        while i < len(source):
            ch: str = source[i]
            if base.markup and ch == '[':
                end: int = java_index_of(source, ']', (_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if end > i:
                    tag: str = java_substring(source, (_jw if (_jw := i + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), end)
                    close: bool = tag.startswith("/") and not (java_predicate(stack, "isEmpty"))
                    next: Span = (GDSwtRichText.Span(stack.get((_jw if (_jw := stack.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) if close else GDSwtRichText.Span(current))
                    if close or next.apply(tag):
                        current.end = plain.length()
                        if current.end > current.begin:
                            spans.add(current)
                        if close:
                            stack.remove((_jw if (_jw := stack.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        else:
                            stack.add(current)
                        current = next
                        current.begin = plain.length()
                        i = end
                        i += 1; continue
            if ch != '\r':
                plain.append(ch)
            i += 1
        current.end = plain.length()
        if current.end > current.begin:
            spans.add(current)
        return str(plain)
    

    def paint(self, style: GDRichText, graphics: Graphics, layer: GDGameLayer, x: int, y: int) -> bool:
        from javax.microedition.lcdui.Graphics import Graphics
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.game.layer.GDRichText import GDRichText
        content: str = layer.Text()
        signature: int = Objects.hash(style.family, style.align, style.size, style.color, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction)
        frame: Frame = self.cache.get(style)
        if frame is None or frame.signature != signature or not (java_equals(frame.source, content)):
            frame = GDSwtRichText.Frame(style, content, signature)
            self.cache.put(style, frame)
            layer.setTextGeometry(frame.width, frame.height)
        alpha: int = min(255, max(0, int(layer.gdObject.opacity)))
        if alpha > 0:
            pixels: list[int] = None
            if alpha == 255:
                pixels = frame.pixels
            else:
                pixels = [0] * (len(frame.pixels))
                for i in range(0, len(pixels)):
                    rgba: int = frame.pixels[i]
                    pixels[i] = ((((((java_idiv(((_jw if (_jw := ((_jw if (_jw := ((rgba) % 0x100000000) >> ((24) & 31)) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * alpha) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 255))) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (rgba & 0xffffff)
            graphics.drawRGB(pixels, 0, frame.width, x, y, frame.width, frame.height, True)
        return True
# from java.awt.BasicStroke import BasicStroke
# from java.awt.Color import Color
# from java.awt.Font import Font
# from java.awt.Graphics2D import Graphics2D
# from java.awt.RenderingHints import RenderingHints
# from java.awt.Shape import Shape
# from java.awt.font.FontRenderContext import FontRenderContext
# from java.awt.font.LineBreakMeasurer import LineBreakMeasurer
# from java.awt.font.TextAttribute import TextAttribute
# from java.awt.font.TextLayout import TextLayout
# from java.awt.geom.AffineTransform import AffineTransform
# from java.awt.image.BufferedImage import BufferedImage
# from java.awt.image.DataBufferInt import DataBufferInt
# from java.text.AttributedString import AttributedString
# from java.util.ArrayList import ArrayList
# from java.util.Locale import Locale
# from java.util.Objects import Objects
# from java.util.WeakHashMap import WeakHashMap
# from javax.microedition.lcdui.Graphics import Graphics
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layer.GDRichText import GDRichText


def _GDSwtRichText_CONTEXT() -> object:
    return FontRenderContext(AffineTransform(), True, True)

lazy_static(GDSwtRichText, "CONTEXT", _GDSwtRichText_CONTEXT)

