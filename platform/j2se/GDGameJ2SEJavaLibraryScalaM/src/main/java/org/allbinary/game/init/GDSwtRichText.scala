/* Generated Code Do Not Modify */
package org.allbinary.game.init

import _root_.java.awt.BasicStroke
import _root_.java.awt.Color
import _root_.java.awt.Font
import _root_.java.awt.Graphics2D
import _root_.java.awt.RenderingHints
import _root_.java.awt.Shape
import _root_.java.awt.font.FontRenderContext
import _root_.java.awt.font.LineBreakMeasurer
import _root_.java.awt.font.TextAttribute
import _root_.java.awt.font.TextLayout
import _root_.java.awt.geom.AffineTransform
import _root_.java.awt.image.BufferedImage
import _root_.java.awt.image.DataBufferInt
import _root_.java.text.AttributedString
import _root_.java.util.ArrayList
import _root_.java.util.Locale
import _root_.java.util.Objects
import _root_.java.util.WeakHashMap
import _root_.javax.microedition.lcdui.Graphics
import _root_.org.allbinary.game.layer.GDGameLayer
import _root_.org.allbinary.game.layer.GDRichText

/** Lay out styled labels into transparent pixels for the existing game graphics surface. */
final class GDSwtRichText extends GDRichText.Renderer {
    import _root_.org.allbinary.game.init.GDSwtRichText.{*}

    private val cache : WeakHashMap[GDRichText, Frame] = new WeakHashMap()

    override def paint(style : GDRichText, graphics : Graphics, layer : GDGameLayer, x : Int, y : Int) : Boolean = {
        val content : String = layer.Text()
        val signature : Int = Objects.hash(style.family, style.align, style.size, style.color, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction)
        var frame : Frame = this.cache.get(style)
        if (((frame == null) || (frame.signature != signature)) || !frame.source.equals(content)) {
            frame = new Frame(style, content, signature)
            this.cache.put(style, frame)
            layer.setTextGeometry(frame.width, frame.height)
        }
        val alpha : Int = Math.min(255, Math.max(0, layer.gdObject.opacity.toInt))
        if (alpha > 0) {
            var pixels : Array[Int] = null
            if (alpha == 255) {
                pixels = frame.pixels
            } else {
                pixels = new Array[Int](frame.pixels.length)

                {
                    var i : Int = 0
                    while (i < pixels.length) {
                        val rgba : Int = frame.pixels(i)
                        pixels(i) = ((((rgba >>> 24) * alpha) / 255) << 24) | (rgba & 0xffffff)
                        i += 1
                    }
                }
            }
            graphics.drawRGB(pixels, 0, frame.width, x, y, frame.width, frame.height, true)
        }
        return true
    }

}

object GDSwtRichText {
    private val CONTEXT : FontRenderContext = new FontRenderContext(new AffineTransform(), true, true)

    final class Span private () {
        import _root_.org.allbinary.game.init.GDSwtRichText.Span.{*}

        var begin : Int = scala.compiletime.uninitialized

        var end : Int = scala.compiletime.uninitialized

        var style : Int = scala.compiletime.uninitialized

        var size : Int = scala.compiletime.uninitialized

        var color_Span : Int = scala.compiletime.uninitialized

        var outline : Int = scala.compiletime.uninitialized

        var shadow : Int = scala.compiletime.uninitialized

        var spacing : Float = scala.compiletime.uninitialized

        var family : String = scala.compiletime.uninitialized

        def this(base : GDRichText) = {
            this()
            this.size = base.size
            this.color_Span = base.color
            this.outline = (if (base.outlineWidth > 0) base.outline else -1)
            this.shadow = (if (base.shadow) base.shadowColor else -1)
            this.family = base.family
        }

        def this(source : Span) = {
            this()
            this.style = source.style
            this.size = source.size
            this.family = source.family
            this.color_Span = source.color_Span
            this.spacing = source.spacing
            this.outline = source.outline
            this.shadow = source.shadow
        }

        def apply(tag : String) : Boolean = {
            val equal : Int = tag.indexOf('=')
            val token : String = (if (equal < 0) tag else tag.substring(0, equal))
            val value : String = tag.substring(equal + 1)
            try {
                token match {
                    case "b" => {
                        this.style |= Font.BOLD

                    }
                    case "i" => {
                        this.style |= Font.ITALIC

                    }
                    case "color" => {
                        this.color_Span = Span.color(value)

                    }
                    case "outline" => {
                        this.outline = Span.color(value)

                    }
                    case "shadow" => {
                        this.shadow = Span.color(value)

                    }
                    case "font" => {
                        this.family = (if ("times".equalsIgnoreCase(value)) "Serif" else value)

                    }
                    case "size" => {
                        this.size = Math.min(512, Math.max(1, Integer.parseInt(value)))

                    }
                    case "spacing" => {
                        this.spacing = _root_.java.lang.Float.parseFloat(value) / Math.max(1, this.size)

                    }
                    case _ => {
                        return false
                    }
                }
                return true
            } catch {
                case breakException: scala.util.boundary.Break[?] => throw breakException
                case invalid : IllegalArgumentException => {
                    return false
                }
            }
            throw new IllegalStateException()
        }

        def attribute(text : AttributedString) : Unit = {
            val font : Font = new Font(this.family, this.style, this.size)
            text.addAttribute(TextAttribute.FAMILY, font.getFamily(), this.begin, this.end)
            text.addAttribute(TextAttribute.SIZE, _root_.java.lang.Float.valueOf(this.size.toFloat), this.begin, this.end)
            text.addAttribute(TextAttribute.FOREGROUND, new Color(this.color_Span), this.begin, this.end)
            if (font.isBold()) {
                text.addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, this.begin, this.end)
            }
            if (font.isItalic()) {
                text.addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, this.begin, this.end)
            }
            if (this.spacing != 0) {
                text.addAttribute(TextAttribute.TRACKING, _root_.java.lang.Float.valueOf(this.spacing), this.begin, this.end)
            }
        }

    }

    object Span {
        private[GDSwtRichText] def color(value : String) : Int = {
            value.toLowerCase(Locale.ROOT) match {
                case "red" => {
                    return 0xff0000
                }
                case "blue" => {
                    return 0x0000ff
                }
                case "green" => {
                    return 0x008000
                }
                case "yellow" => {
                    return 0xffff00
                }
                case "white" => {
                    return 0xffffff
                }
                case "black" => {
                    return 0
                }
                case _ => {
                    return GDRichText.rgb(value)
                }
            }
            throw new IllegalStateException()
        }

    }

    final class Line(param_layout : TextLayout, param_start : Int, param_baseline : Int) {

        var layout : TextLayout = scala.compiletime.uninitialized

        var start : Int = scala.compiletime.uninitialized

        var baseline : Int = scala.compiletime.uninitialized

        //Constructor
        {
            val layout : TextLayout = param_layout
            val start : Int = param_start
            val baseline : Int = param_baseline
            this.layout = layout
            this.start = start
            this.baseline = baseline
        }

    }

    private def parse(source : String, base : GDRichText, spans : ArrayList[Span]) : String = {
        val stack : ArrayList[Span] = new ArrayList()
        val plain : _root_.java.lang.StringBuilder = new _root_.java.lang.StringBuilder()
        var current : Span = new Span(base)

        {
            var i : Int = 0
            while (i < source.length()) {
                scala.util.boundary { (continue_N96947 : scala.util.boundary.Label[Unit]) ?=>
                    val ch : Char = source.charAt(i)
                    if (base.markup && (ch == '[')) {
                        val end : Int = source.indexOf(']', i + 1)
                        if (end > i) {
                            val tag : String = source.substring(i + 1, end)
                            val close : Boolean = tag.startsWith("/") && !stack.isEmpty()
                            val next : Span = (if (close) new Span(stack.get(stack.size() - 1)) else new Span(current))
                            if (close || next.apply(tag)) {
                                current.end = plain.length()
                                if (current.end > current.begin) {
                                    spans.add(current)
                                }
                                if (close) {
                                    stack.remove(stack.size() - 1)
                                } else {
                                    stack.add(current)
                                }
                                current = next
                                current.begin = plain.length()
                                i = end
                                scala.util.boundary.break()(using continue_N96947)
                            }
                        }
                    }
                    if (ch != '\r') {
                        plain.append(ch)
                    }
                }
                i += 1
            }
        }
        current.end = plain.length()
        if (current.end > current.begin) {
            spans.add(current)
        }
        return plain.toString()
    }

    final class Frame(param_style : GDRichText, param_source : String, param_signature : Int) {

        private[GDSwtRichText] var source : String = scala.compiletime.uninitialized

        private[GDSwtRichText] var signature : Int = scala.compiletime.uninitialized

        private[GDSwtRichText] var width : Int = scala.compiletime.uninitialized

        private[GDSwtRichText] var height : Int = scala.compiletime.uninitialized

        private[GDSwtRichText] var pixels : Array[Int] = scala.compiletime.uninitialized

        //Constructor
        {
            val style : GDRichText = param_style
            val source : String = param_source
            val signature : Int = param_signature
            this.source = source
            this.signature = signature
            val spans : ArrayList[Span] = new ArrayList()
            val plain : String = GDSwtRichText.parse(source, style, spans)
            style.drawnStyles = spans.size()
            val text : AttributedString = new AttributedString((if (plain.isEmpty()) " " else plain))

            {
                val iterator_N98694 = spans.iterator()
                while (iterator_N98694.hasNext()) {
                    val span : Span = iterator_N98694.next().asInstanceOf[Span]
                    span.attribute(text)
                }
            }
            if (plain.isEmpty()) {
                text.addAttribute(TextAttribute.FONT, new Font(style.family, Font.PLAIN, style.size))
            }
            val lines : ArrayList[Line] = new ArrayList()
            val measure : LineBreakMeasurer = new LineBreakMeasurer(text.getIterator(), GDSwtRichText.CONTEXT)
            var top : Int = 2
            var widest : Int = 1
            val widthLimit : Int = (if (style.wrap > 0) Math.min(style.wrap, 4096) else 4096)

            {
                while ((measure.getPosition() < plain.length()) && (top < 4096)) {
                    scala.util.boundary { (continue_N99199 : scala.util.boundary.Label[Unit]) ?=>
                        val first : Int = measure.getPosition()
                        if (plain.charAt(first) == '\n') {
                            measure.setPosition(first + 1)
                            top += style.size
                            scala.util.boundary.break()(using continue_N99199)
                        }
                        val next : Int = plain.indexOf('\n', first)
                        val layout : TextLayout = measure.nextLayout(widthLimit, (if (next < 0) plain.length() else next), false)
                        top += Math.ceil(layout.getAscent()).toInt
                        lines.add(new Line(layout, first, top))
                        widest = Math.max(widest, Math.ceil(layout.getAdvance()).toInt)
                        top += Math.ceil(layout.getDescent() + layout.getLeading()).toInt
                        if (next == measure.getPosition()) {
                            measure.setPosition(next + 1)
                        }
                    }
                }
            }
            style.drawnLines = lines.size()
            this.width = Math.min(4104, ((if (style.wrap > 0) widthLimit else widest)) + 8)
            this.height = Math.min(4104, top + 6)
            val image : BufferedImage = new BufferedImage(this.width, this.height, BufferedImage.TYPE_INT_ARGB)
            val g : Graphics2D = image.createGraphics()
            try {
                g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON)
                g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON)

                {
                    val iterator_N100463 = lines.iterator()
                    while (iterator_N100463.hasNext()) {
                        val line : Line = iterator_N100463.next().asInstanceOf[Line]
                        val layout : TextLayout = line.layout
                        val spare : Float = (this.width - 8) - layout.getAdvance()
                        val x : Float = 2 + ((if ("center".equals(style.align)) spare / 2 else (if ("right".equals(style.align)) spare else 0)))
                        val position : AffineTransform = AffineTransform.getTranslateInstance(x, line.baseline)

                        {
                            val iterator_N100811 = spans.iterator()
                            while (iterator_N100811.hasNext()) {
                                val span : Span = iterator_N100811.next().asInstanceOf[Span]
                                scala.util.boundary { (continue_N100811 : scala.util.boundary.Label[Unit]) ?=>
                                    if ((span.shadow < 0) && (span.outline < 0)) {
                                        scala.util.boundary.break()(using continue_N100811)
                                    }
                                    val start : Int = Math.max(0, span.begin - line.start)
                                    val end : Int = Math.min(layout.getCharacterCount(), span.end - line.start)
                                    if (start >= end) {
                                        scala.util.boundary.break()(using continue_N100811)
                                    }
                                    val glyphs : Shape = layout.getOutline(position)
                                    val selection : Shape = position.createTransformedShape(layout.getLogicalHighlightShape(start, end))
                                    g.setClip(selection)
                                    if (span.shadow >= 0) {
                                        val distance : Int = (if (style.markup) 2 else style.distance)
                                        val angle : Double = (if (style.markup) Math.PI / 4 else Math.toRadians(style.direction))
                                        val shadow : AffineTransform = AffineTransform.getTranslateInstance(distance * Math.cos(angle), distance * Math.sin(angle))
                                        g.setColor(new Color(span.shadow))
                                        g.fill(shadow.createTransformedShape(glyphs))
                                    }
                                    if (span.outline >= 0) {
                                        g.setColor(new Color(span.outline))
                                        g.setStroke(new BasicStroke(Math.max(1, style.outlineWidth) * 2f))
                                        g.draw(glyphs)
                                    }
                                    g.setClip(null)
                                }
                            }
                        }
                        layout.draw(g, x, line.baseline)
                    }
                }
            } finally {
                g.dispose()
            }
            this.pixels = (image.getRaster().getDataBuffer().asInstanceOf[DataBufferInt]).getData()
        }

    }

}


