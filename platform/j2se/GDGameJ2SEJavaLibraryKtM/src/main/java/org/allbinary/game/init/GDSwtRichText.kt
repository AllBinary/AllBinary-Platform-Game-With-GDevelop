
/* Generated Code Do Not Modify */
package org.allbinary.game.init

import java.awt.geom.AffineTransform
import java.util.ArrayList
import java.text.AttributedString
import java.awt.BasicStroke
import java.awt.image.BufferedImage
import java.awt.Color
import java.awt.image.DataBufferInt
import java.awt.Font
import java.awt.font.FontRenderContext
import org.allbinary.game.layer.GDGameLayer
import org.allbinary.game.layer.GDRichText
import javax.microedition.lcdui.Graphics
import java.awt.Graphics2D
import java.awt.font.LineBreakMeasurer
import java.util.Locale
import java.util.Objects
import java.awt.RenderingHints
import java.awt.Shape
import java.awt.font.TextAttribute
import java.awt.font.TextLayout
import java.util.WeakHashMap

open class GDSwtRichText : GDRichText.Renderer {
    companion object {
        private val CONTEXT: FontRenderContext = FontRenderContext(AffineTransform(), true, true)

        private fun parse(source: String?, base: GDRichText?, spans: ArrayList<GDSwtRichText.Span?>?): String? {
            val stack: ArrayList<GDSwtRichText.Span?> = ArrayList<GDSwtRichText.Span?>()
            val plain: StringBuilder = StringBuilder()
            var current: GDSwtRichText.Span? = GDSwtRichText.Span(base)
            var i: Int = 0
            var first = true
            while (true) {
                if (first) {
                    first = false
                } else {
                    i++
                }
                if (!(i < source!!.length)) {
                    break
                }
                val ch: Char = source!![i]
                if (base!!.markup && ch.code == 91) {
                    val end: Int = (source!! as java.lang.String).indexOf(93, i + 1)
                    if (end > i) {
                        val tag: String = source!!.substring(i + 1, end)
                        val close: Boolean = tag.startsWith("/") && !stack.isEmpty()
                        val next: GDSwtRichText.Span = if (close) GDSwtRichText.Span(stack.get(stack.size - 1)) else GDSwtRichText.Span(current)
                        if (close || next.apply(tag)) {
                            current!!.end = plain.length
                            if (current!!.end > current!!.begin) {
                                spans!!.add(current)
                            }
                            if (close) {
                                stack.removeAt(stack.size - 1)
                            } else {
                                stack.add(current)
                            }
                            current = next
                            current!!.begin = plain.length
                            i = end
                            continue
                        }
                    }
                }
                if (ch.code != 13) {
                    plain.append(ch)
                }
            }
            current!!.end = plain.length
            if (current!!.end > current!!.begin) {
                spans!!.add(current)
            }
            return plain.toString()
        }

    }

    constructor() : super()

    private val cache: WeakHashMap<GDRichText?, GDSwtRichText.Frame?> = WeakHashMap<GDRichText?, GDSwtRichText.Frame?>()

    open class Span : java.lang.Object {
        companion object {
            private fun color(value: String?): Int {
                when ((value!! as java.lang.String).toLowerCase(Locale.ROOT)) {
                    "red" -> {
                        return 16711680
                    }
                    "blue" -> {
                        return 255
                    }
                    "green" -> {
                        return 32768
                    }
                    "yellow" -> {
                        return 16776960
                    }
                    "white" -> {
                        return 16777215
                    }
                    "black" -> {
                        return 0
                    }
                    else -> {
                        return GDRichText.rgb(value)
                    }
                }
                throw IllegalStateException()
            }

        }

        @JvmField var begin: Int = 0

        @JvmField var end: Int = 0

        @JvmField var style: Int = 0

        @JvmField var size: Int = 0

        @JvmField var color: Int = 0

        @JvmField var outline: Int = 0

        @JvmField var shadow: Int = 0

        @JvmField var spacing: Float = 0.0f

        @JvmField var family: String? = null

        constructor(base: GDRichText?) : super() {
            this.size = base!!.size
            this.color = base!!.color
            this.outline = if (base!!.outlineWidth > 0) base!!.outline else -1
            this.shadow = if (base!!.shadow) base!!.shadowColor else -1
            this.family = base!!.family
        }

        constructor(source: GDSwtRichText.Span?) : super() {
            this.style = source!!.style
            this.size = source!!.size
            this.family = source!!.family
            this.color = source!!.color
            this.spacing = source!!.spacing
            this.outline = source!!.outline
            this.shadow = source!!.shadow
        }

        open fun apply(tag: String?): Boolean {
            val equal: Int = (tag!! as java.lang.String).indexOf(61)
            val token: String? = if (equal < 0) tag else tag!!.substring(0, equal)
            val value: String = tag!!.substring(equal + 1)
            try {
                when (token!!) {
                    "b" -> {
                        this.style = this.style or Font.BOLD
                    }
                    "i" -> {
                        this.style = this.style or Font.ITALIC
                    }
                    "color" -> {
                        this.color = GDSwtRichText.Span.color(value)
                    }
                    "outline" -> {
                        this.outline = GDSwtRichText.Span.color(value)
                    }
                    "shadow" -> {
                        this.shadow = GDSwtRichText.Span.color(value)
                    }
                    "font" -> {
                        this.family = if ("times".equals(value, ignoreCase = true)) "Serif" else value
                    }
                    "size" -> {
                        this.size = Math.min(512, Math.max(1, java.lang.Integer.parseInt(value)))
                    }
                    "spacing" -> {
                        this.spacing = java.lang.Float.parseFloat(value) / Math.max(1, this.size).toFloat()
                    }
                    else -> {
                        return false
                    }
                }
                return true
            } catch (invalid: IllegalArgumentException) {
                return false
            }
            throw IllegalStateException()
        }

        open fun attribute(text: AttributedString?) {
            val font: Font = Font(this.family, this.style, this.size)
            text!!.addAttribute(TextAttribute.FAMILY, font.getFamily(), this.begin, this.end)
            text!!.addAttribute(TextAttribute.SIZE, this.size.toFloat(), this.begin, this.end)
            text!!.addAttribute(TextAttribute.FOREGROUND, Color(this.color), this.begin, this.end)
            if (font.isBold()) {
                text!!.addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, this.begin, this.end)
            }
            if (font.isItalic()) {
                text!!.addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, this.begin, this.end)
            }
            if (this.spacing != 0.0f) {
                text!!.addAttribute(TextAttribute.TRACKING, this.spacing, this.begin, this.end)
            }
        }

    }

    open class Line : java.lang.Object {
        @JvmField var layout: TextLayout? = null

        @JvmField var start: Int = 0

        @JvmField var baseline: Int = 0

        constructor(layout: TextLayout?, start: Int, baseline: Int) : super() {
            this.layout = layout
            this.start = start
            this.baseline = baseline
        }

    }

    open class Frame : java.lang.Object {
        internal var source: String? = null

        internal var signature: Int = 0

        internal var width: Int = 0

        internal var height: Int = 0

        internal var pixels: IntArray? = null

        constructor(style: GDRichText?, source: String?, signature: Int) : super() {
            this.source = source
            this.signature = signature
            val spans: ArrayList<GDSwtRichText.Span?> = ArrayList<GDSwtRichText.Span?>()
            val plain: String? = GDSwtRichText.parse(source, style, spans)
            style!!.drawnStyles = spans.size
            val text: AttributedString = AttributedString((if (plain!!.isEmpty()) " " else plain))
            for (span in spans) {
                span!!.attribute(text)
            }
            if (plain!!.isEmpty()) {
                text.addAttribute(TextAttribute.FONT, Font(style!!.family, Font.PLAIN, style!!.size))
            }
            val lines: ArrayList<GDSwtRichText.Line?> = ArrayList<GDSwtRichText.Line?>()
            val measure: LineBreakMeasurer = LineBreakMeasurer(text.getIterator(), GDSwtRichText.CONTEXT)
            var top: Int = 2
            var widest: Int = 1
            val widthLimit: Int = if (style!!.wrap > 0) Math.min(style!!.wrap, 4096) else 4096
            while (measure.getPosition() < plain!!.length && top < 4096) {
                val first: Int = measure.getPosition()
                if (plain!![first].code == 10) {
                    measure.setPosition(first + 1)
                    top += style!!.size
                    continue
                }
                val next: Int = (plain!! as java.lang.String).indexOf(10, first)
                val layout: TextLayout? = measure.nextLayout(widthLimit.toFloat(), (if (next < 0) plain!!.length else next), false)
                top += Math.ceil(layout!!.getAscent().toDouble()).toInt()
                lines.add(GDSwtRichText.Line(layout, first, top))
                widest = Math.max(widest, Math.ceil(layout!!.getAdvance().toDouble()).toInt())
                top += Math.ceil((layout!!.getDescent() + layout!!.getLeading()).toDouble()).toInt()
                if (next == measure.getPosition()) {
                    measure.setPosition(next + 1)
                }
            }
            style!!.drawnLines = lines.size
            this.width = Math.min(4104, (if (style!!.wrap > 0) widthLimit else widest) + 8)
            this.height = Math.min(4104, top + 6)
            val image: BufferedImage = BufferedImage(this.width, this.height, BufferedImage.TYPE_INT_ARGB)
            val g: Graphics2D? = image.createGraphics()
            try {
                g!!.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON)
                g!!.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON)
                for (line in lines) {
                    val layout_1: TextLayout? = line!!.layout
                    val spare: Float = (this.width - 8).toFloat() - layout_1!!.getAdvance()
                    val x: Float = 2.0f + (if ("center".equals(style!!.align)) spare / 2.0f else if ("right".equals(style!!.align)) spare else 0.0f)
                    val position: AffineTransform? = AffineTransform.getTranslateInstance(x.toDouble(), line!!.baseline.toDouble())
                    for (span_1 in spans) {
                        if (span_1!!.shadow < 0 && span_1!!.outline < 0) {
                            continue
                        }
                        val start: Int = Math.max(0, span_1!!.begin - line!!.start)
                        val end: Int = Math.min(layout_1!!.getCharacterCount(), span_1!!.end - line!!.start)
                        if (start >= end) {
                            continue
                        }
                        val glyphs: Shape? = layout_1!!.getOutline(position)
                        val selection: Shape? = position!!.createTransformedShape(layout_1!!.getLogicalHighlightShape(start, end))
                        g!!.setClip(selection)
                        if (span_1!!.shadow >= 0) {
                            val distance: Int = if (style!!.markup) 2 else style!!.distance
                            val angle: Double = if (style!!.markup) Math.PI / 4.0 else Math.toRadians(style!!.direction)
                            val shadow: AffineTransform? = AffineTransform.getTranslateInstance(distance.toDouble() * Math.cos(angle), distance.toDouble() * Math.sin(angle))
                            g!!.setColor(Color(span_1!!.shadow))
                            g!!.fill(shadow!!.createTransformedShape(glyphs))
                        }
                        if (span_1!!.outline >= 0) {
                            g!!.setColor(Color(span_1!!.outline))
                            g!!.setStroke(BasicStroke(Math.max(1, style!!.outlineWidth).toFloat() * 2.0f))
                            g!!.draw(glyphs)
                        }
                        g!!.setClip(null)
                    }
                    layout_1!!.draw(g, x, line!!.baseline.toFloat())
                }
            } finally {
                g!!.dispose()
            }
            this.pixels = (image.getRaster()!!.getDataBuffer() as DataBufferInt?)!!.getData()
        }

    }

    public override fun paint(style: GDRichText?, graphics: Graphics?, layer: GDGameLayer?, x: Int, y: Int): Boolean {
        val content: String = layer!!.Text()
        val signature: Int = Objects.hash(style!!.family, style!!.align, style!!.size, style!!.color, style!!.wrap, style!!.shadow, style!!.shadowColor, style!!.outline, style!!.outlineWidth, style!!.distance, style!!.direction)
        var frame: GDSwtRichText.Frame? = this.cache.get(style)
        if (frame == null || frame!!.signature != signature || !frame!!.source!!.equals(content)) {
            frame = GDSwtRichText.Frame(style, content, signature)
            this.cache.put(style, frame)
            layer!!.setTextGeometry(frame!!.width, frame!!.height)
        }
        val alpha: Int = Math.min(255, Math.max(0, layer!!.gdObject.opacity.toInt()))
        if (alpha > 0) {
            var pixels: IntArray? = null
            if (alpha == 255) {
                pixels = frame!!.pixels
            } else {
                pixels = IntArray(frame!!.pixels!!.size)
                var i: Int = 0
                while (i < pixels!!.size) {
                    val rgba: Int = frame!!.pixels!![i]
                    pixels!![i] = ((rgba ushr 24) * alpha / 255 shl 24) or (rgba and 16777215)
                    i++
                }
            }
            graphics!!.drawRGB(pixels!!, 0, frame!!.width, x, y, frame!!.width, frame!!.height, true)
        }
        return true
    }

}


