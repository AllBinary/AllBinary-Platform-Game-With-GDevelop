// Generated Code Do Not Modify
// package org.allbinary.game.init

import "../../../../allbinary_java" for JObject, JException, JR, IllegalArgumentException
import "../../../../org/allbinary/game/layer/GDRichText" for GDRichText_Renderer

// Lay out styled labels into transparent pixels for the existing game graphics surface. 
class GDSwtRichText is GDRichText_Renderer {
  javaClassName { "org.allbinary.game.init.GDSwtRichText" }

    static CONTEXT {
    if (__CONTEXT_set == null) {
      __CONTEXT_set = true
      __CONTEXT = FontRenderContext.new(AffineTransform.new(), true, true)
    }
    return __CONTEXT
  }
  static CONTEXT=(value) {
    __CONTEXT_set = true
    __CONTEXT = value
  }
  cache { _cache }
  cache=(value) { _cache = value }

  initZeroes_GDSwtRichText() {
    _cache = null
  }
  initFields_GDSwtRichText() {
        _cache = WeakHashMap.new()
  }

  construct new() {
    initZeroes_GDSwtRichText()
    super()
    initFields_GDSwtRichText()
  }
    

    static parse(source, base, spans) {
        var stack = ArrayList.new()
        var plain = StringBuilder.new()
        var current = GDSwtRichText_Span.new(base)
        if (true) {
            var i = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    i = JR.i32(i + 1)
                }
                jfirst = false
                if (!((i < JR.length(source)))) break
            var ch = JR.charAt(source, i)
            if ((base.markup && (ch == "[".bytes[0]))) {
                var end = JR.indexOf(source, "]".bytes[0], JR.i32(i + 1))
                if ((end > i)) {
                    var tag = JR.substring(source, JR.i32(i + 1), end)
                    var close = (tag.startsWith("/") && !stack.isEmpty())
                    var next = (close ? GDSwtRichText_Span.new(stack.get(JR.i32(stack.size() - 1))) : GDSwtRichText_Span.new(current))
                    if ((close || next.apply(tag))) {
                        current.end = JR.length(plain)
                        if ((current.end > current.begin)) {
                            spans.add(current)
                        }
                        if (close) {
                            stack.remove(JR.i32(stack.size() - 1))
                        } else {
                            stack.add(current)
                        }
                        current = next
                        current.begin = JR.length(plain)
                        i = end
                        continue
                    }
                }
            }
            if ((ch != "\r".bytes[0])) {
                plain.append(JR.chr(ch))
            }
            }
        }
        current.end = JR.length(plain)
        if ((current.end > current.begin)) {
            spans.add(current)
        }
        return JR.objectString(plain)
    }
    

    paint(style, graphics, layer, x, y) {
        var content = layer.Text()
        var signature = Objects.hash(style.family, style.align, style.size, style.color, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction)
        var frame = _cache.get(style)
        if ((((frame == null) || (frame.signature != signature)) || !JR.objectEquals(frame.source, content))) {
            frame = GDSwtRichText_Frame.new(style, content, signature)
            _cache.put(style, frame)
            layer.setTextGeometry(frame.width, frame.height)
        }
        var alpha = (255).min((0).max(JR.d2i(layer.gdObject.opacity)))
        if ((alpha > 0)) {
            var pixels = null
            if ((alpha == 255)) {
                pixels = frame.pixels
            } else {
                pixels = List.filled(frame.pixels.count, 0)
                if (true) {
                    var i = 0
                    var jfirst = true
                    while (true) {
                        if (!jfirst) {
                            i = JR.i32(i + 1)
                        }
                        jfirst = false
                        if (!((i < pixels.count))) break
                    var rgba = frame.pixels[i]
                    pixels[i] = JR.or((JR.shl((JR.idiv((JR.imul((JR.ushr(rgba, 24)), alpha)), 255)), 24)), (JR.and(rgba, 0xffffff)))
                    }
                }
            }
            graphics.drawRGB(pixels, 0, frame.width, x, y, frame.width, frame.height, true)
        }
        return true
    }
}

import "../../../../java/awt/BasicStroke" for BasicStroke
import "../../../../java/awt/Color" for Color
import "../../../../java/awt/Font" for Font
import "../../../../java/awt/RenderingHints" for RenderingHints
import "../../../../java/awt/font/FontRenderContext" for FontRenderContext
import "../../../../java/awt/font/LineBreakMeasurer" for LineBreakMeasurer
import "../../../../java/awt/font/TextAttribute" for TextAttribute
import "../../../../java/awt/geom/AffineTransform" for AffineTransform
import "../../../../java/awt/image/BufferedImage" for BufferedImage
import "../../../../java/text/AttributedString" for AttributedString
import "../../../../java/util/ArrayList" for ArrayList
import "../../../../java/util/Locale" for Locale
import "../../../../java/util/Objects" for Objects
import "../../../../java/util/WeakHashMap" for WeakHashMap
import "../../../../org/allbinary/game/layer/GDRichText" for GDRichText
import "../../../../java/lang/StringBuilder" for StringBuilder
import "../../../../java/lang/Math" for Math

class GDSwtRichText_Span is JObject {
  javaClassName { "org.allbinary.game.init.GDSwtRichText_Span" }

  begin { _begin }
  begin=(value) { _begin = value }
  end { _end }
  end=(value) { _end = value }
  style { _style }
  style=(value) { _style = value }
  size { _size }
  size=(value) { _size = value }
  color { _color }
  color=(value) { _color = value }
  outline { _outline }
  outline=(value) { _outline = value }
  shadow { _shadow }
  shadow=(value) { _shadow = value }
  spacing { _spacing }
  spacing=(value) { _spacing = value }
  family { _family }
  family=(value) { _family = value }

  initZeroes_GDSwtRichText_Span() {
    _begin = 0
    _end = 0
    _style = 0
    _size = 0
    _color = 0
    _outline = 0
    _shadow = 0
    _spacing = 0.0
    _family = null
  }
  initFields_GDSwtRichText_Span() {
            
            
            
            
            
            
            
            
            
  }
        
        construct new(jp1) {
    initZeroes_GDSwtRichText_Span()
    if (JR.matchesType(jp1, "GDRichText")) {
        var base = jp1
        super()
        initFields_GDSwtRichText_Span()
            _size = base.size
            _color = base.color
            _outline = ((base.outlineWidth > 0) ? base.outline : -1)
            _shadow = (base.shadow ? base.shadowColor : -1)
            _family = base.family
    } else {
        var source = jp1
        super()
        initFields_GDSwtRichText_Span()
            _style = source.style
            _size = source.size
            _family = source.family
            _color = source.color
            _spacing = source.spacing
            _outline = source.outline
            _shadow = source.shadow
    }
        }
        
        

        static color(value) {
            var jswitch0 = JR.toLowerCase(value, Locale.ROOT)
            if (jswitch0 == "red") {
                    return 0xff0000
            } else if (jswitch0 == "blue") {
                    return 0x0000ff
            } else if (jswitch0 == "green") {
                    return 0x008000
            } else if (jswitch0 == "yellow") {
                    return 0xffff00
            } else if (jswitch0 == "white") {
                    return 0xffffff
            } else if (jswitch0 == "black") {
                    return 0
            } else {
                    return GDRichText.rgb(value)
            }
        }
        

        apply(tag) {
            var equal = JR.indexOf(tag, "=".bytes[0])
            var token = ((equal < 0) ? tag : JR.substring(tag, 0, equal))
            var value = JR.substring(tag, JR.i32(equal + 1))
            var jerror0 = Fiber.new {
                var jswitch1 = token
                if (jswitch1 == "b") {
                        _style = JR.or(_style, Font.BOLD)
                        
                } else if (jswitch1 == "i") {
                        _style = JR.or(_style, Font.ITALIC)
                        
                } else if (jswitch1 == "color") {
                        _color = GDSwtRichText_Span.color(value)
                        
                } else if (jswitch1 == "outline") {
                        _outline = GDSwtRichText_Span.color(value)
                        
                } else if (jswitch1 == "shadow") {
                        _shadow = GDSwtRichText_Span.color(value)
                        
                } else if (jswitch1 == "font") {
                        _family = (JR.equalsIgnoreCase("times", value) ? "Serif" : value)
                        
                } else if (jswitch1 == "size") {
                        _size = (512).min((1).max(JR.parseInt(value, 10)))
                        
                } else if (jswitch1 == "spacing") {
                        _spacing = (JR.parseDouble(value) / (1).max(_size))
                        
                } else {
                        return JR.methodReturn(false)
                }
                return JR.methodReturn(true)
            }.try()
            if (jerror0 != null && !JR.isMethodReturn(jerror0)) {
                var jcaught0 = JR.caught(jerror0)
                if (JR.isA(jcaught0, "IllegalArgumentException")) {
                    var invalid = jcaught0
                return false
                } else {
                    Fiber.abort(jcaught0)
                }
            }
            if (JR.isMethodReturn(jerror0)) return jerror0.value
        }
        

        attribute(text) {
            var font = Font.new(_family, _style, _size)
            text.addAttribute(TextAttribute.FAMILY, font.getFamily(), _begin, _end)
            text.addAttribute(TextAttribute.SIZE, _size, _begin, _end)
            text.addAttribute(TextAttribute.FOREGROUND, Color.new(_color), _begin, _end)
            if (font.isBold()) {
                text.addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, _begin, _end)
            }
            if (font.isItalic()) {
                text.addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, _begin, _end)
            }
            if ((_spacing != 0)) {
                text.addAttribute(TextAttribute.TRACKING, _spacing, _begin, _end)
            }
        }
}

class GDSwtRichText_Line is JObject {
  javaClassName { "org.allbinary.game.init.GDSwtRichText_Line" }

  layout { _layout }
  layout=(value) { _layout = value }
  start { _start }
  start=(value) { _start = value }
  baseline { _baseline }
  baseline=(value) { _baseline = value }

  initZeroes_GDSwtRichText_Line() {
    _layout = null
    _start = 0
    _baseline = 0
  }
  initFields_GDSwtRichText_Line() {
            
            
            
  }
        
        construct new(layout, start, baseline) {
    initZeroes_GDSwtRichText_Line()
        super()
        initFields_GDSwtRichText_Line()
            _layout = layout
            _start = start
            _baseline = baseline
        }
}

class GDSwtRichText_Frame is JObject {
  javaClassName { "org.allbinary.game.init.GDSwtRichText_Frame" }

  source { _source }
  source=(value) { _source = value }
  signature { _signature }
  signature=(value) { _signature = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }
  pixels { _pixels }
  pixels=(value) { _pixels = value }

  initZeroes_GDSwtRichText_Frame() {
    _source = null
    _signature = 0
    _width = 0
    _height = 0
    _pixels = null
  }
  initFields_GDSwtRichText_Frame() {
            
            
            
            
            
  }
        
        construct new(style, source, signature) {
    initZeroes_GDSwtRichText_Frame()
        super()
        initFields_GDSwtRichText_Frame()
            _source = source
            _signature = signature
            var spans = ArrayList.new()
            var plain = GDSwtRichText.parse(source, style, spans)
            style.drawnStyles = spans.size()
            var text = AttributedString.new((plain.isEmpty ? " " : plain))
            for (span in JR.iterable(spans)) {
                span.attribute(text)
            }
            if (plain.isEmpty) {
                text.addAttribute(TextAttribute.FONT, Font.new(style.family, Font.PLAIN, style.size))
            }
            var lines = ArrayList.new()
            var measure = LineBreakMeasurer.new(text.getIterator(), GDSwtRichText.CONTEXT)
            var top = 2
            var widest = 1
            var widthLimit = ((style.wrap > 0) ? (style.wrap).min(4096) : 4096)
            while (((measure.getPosition() < JR.length(plain)) && (top < 4096))) {
                var first = measure.getPosition()
                if ((JR.charAt(plain, first) == "\n".bytes[0])) {
                    measure.setPosition(JR.i32(first + 1))
                    top = JR.i32(top + style.size)
                    continue
                }
                var next = JR.indexOf(plain, "\n".bytes[0], first)
                var layout = measure.nextLayout(widthLimit, ((next < 0) ? JR.length(plain) : next), false)
                top = JR.i32(top + JR.d2i((layout.getAscent()).ceil))
                lines.add(GDSwtRichText_Line.new(layout, first, top))
                widest = (widest).max(JR.d2i((layout.getAdvance()).ceil))
                top = JR.i32(top + JR.d2i((JR.i32(layout.getDescent() + layout.getLeading())).ceil))
                if ((next == measure.getPosition())) {
                    measure.setPosition(JR.i32(next + 1))
                }
            }
            style.drawnLines = lines.size()
            _width = (4104).min(JR.i32((((style.wrap > 0) ? widthLimit : widest)) + 8))
            _height = (4104).min(JR.i32(top + 6))
            var image = BufferedImage.new(_width, _height, BufferedImage.TYPE_INT_ARGB)
            var g = image.createGraphics()
            var jerror1 = Fiber.new {
                g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON)
                g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON)
                for (line in JR.iterable(lines)) {
                    var layout = line.layout
                    var spare = (JR.i32(_width - 8) - layout.getAdvance())
                    var x = (2 + ((JR.objectEquals("center", style.align) ? (spare / 2) : (JR.objectEquals("right", style.align) ? spare : 0))))
                    var position = AffineTransform.getTranslateInstance(x, line.baseline)
                    for (span in JR.iterable(spans)) {
                        if (((span.shadow < 0) && (span.outline < 0))) {
                            continue
                        }
                        var start = (0).max((span.begin - line.start))
                        var end = (layout.getCharacterCount()).min((span.end - line.start))
                        if ((start >= end)) {
                            continue
                        }
                        var glyphs = layout.getOutline(position)
                        var selection = position.createTransformedShape(layout.getLogicalHighlightShape(start, end))
                        g.setClip(selection)
                        if ((span.shadow >= 0)) {
                            var distance = (style.markup ? 2 : style.distance)
                            var angle = (style.markup ? (Math.PI / 4) : ((style.direction) * Num.pi / 180))
                            var shadow = AffineTransform.getTranslateInstance((distance * (angle).cos), (distance * (angle).sin))
                            g.setColor(Color.new(span.shadow))
                            g.fill(shadow.createTransformedShape(glyphs))
                        }
                        if ((span.outline >= 0)) {
                            g.setColor(Color.new(span.outline))
                            g.setStroke(BasicStroke.new(((1).max(style.outlineWidth) * 2)))
                            g.draw(glyphs)
                        }
                        g.setClip(null)
                    }
                    layout.draw(g, x, line.baseline)
                }
            }.try()
            if (true) {
                g.dispose()
            }
            if (jerror1 != null) Fiber.abort(jerror1)
            _pixels = (image.getRaster().getDataBuffer()).getData()
        }
}

