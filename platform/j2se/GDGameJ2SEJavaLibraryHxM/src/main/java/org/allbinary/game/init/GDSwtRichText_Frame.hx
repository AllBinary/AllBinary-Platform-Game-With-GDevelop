// Generated Code Do Not Modify
package org.allbinary.game.init;

//import java.awt.BasicStroke;
//import java.awt.Color;
//import java.awt.Font;
//import java.awt.Graphics2D;
//import java.awt.RenderingHints;
//import java.awt.Shape;
//import java.awt.font.FontRenderContext;
//import java.awt.font.LineBreakMeasurer;
//import java.awt.font.TextAttribute;
//import java.awt.font.TextLayout;
//import java.awt.geom.AffineTransform;
//import java.awt.image.BufferedImage;
//import java.awt.image.DataBufferInt;
//import java.text.AttributedString;
import jre.util.ArrayList;
import jre.util.Locale;
//import java.util.Objects;
import jre.util.WeakHashMap;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRichText;
using StringTools;
using jre.lang.JavaStringMethods;

@:allow(org.allbinary.game.init) class GDSwtRichText_Frame {
    private final source : String;
    private final signature : Int;
    private final width : Int;
    private final height : Int;
    private final pixels : haxe.ds.Vector<Int>;
    public function new(style : GDRichText, source : String, signature : Int) {
        this.source = source;
        this.signature = signature;
        final spans : ArrayList<GDSwtRichText_Span> = new ArrayList();
        final plain : String = GDSwtRichText.parse(source, style, spans);
        style.drawnStyles = spans.size();
        final text : AttributedString = new AttributedString(((plain.length == 0) ? " " : plain));
        for (jforeachN66540 in jre.lang.JavaIterable.of(spans)) {
            var span : GDSwtRichText_Span = jforeachN66540;
            span.attribute(text);
        }
        if ((plain.length == 0)) {
            text.addAttribute(TextAttribute.FONT, new Font(style.family, Font.PLAIN, style.size));
        }
        final lines : ArrayList<GDSwtRichText_Line> = new ArrayList();
        final measure : LineBreakMeasurer = new LineBreakMeasurer(text.getIterator(), GDSwtRichText.CONTEXT);
        var top : Int = 2;
        var widest : Int = 1;
        final widthLimit : Int = (style.wrap > 0 ? jre.lang.JavaMath.min(style.wrap, 4096) : 4096);
        while (measure.getPosition() < plain.length && top < 4096) {
            final first : Int = measure.getPosition();
            if (plain.charCodeAt(first) == "\n".code) {
                measure.setPosition(first + 1);
                top += style.size;
                continue;
            }
            final next : Int = plain.indexOf(String.fromCharCode("\n".code), first);
            final layout : TextLayout = measure.nextLayout(widthLimit, (next < 0 ? plain.length : next), false);
            top += jre.lang.JavaMath.d2i(Math.fceil(layout.getAscent()));
            lines.add(new GDSwtRichText_Line(layout, first, top));
            widest = jre.lang.JavaMath.imax(widest, jre.lang.JavaMath.d2i(Math.fceil(layout.getAdvance())));
            top += jre.lang.JavaMath.d2i(Math.fceil(layout.getDescent() + layout.getLeading()));
            if (next == measure.getPosition()) {
                measure.setPosition(next + 1);
            }
        }
        style.drawnLines = lines.size();
        this.width = jre.lang.JavaMath.imin(4104, ((style.wrap > 0 ? widthLimit : widest)) + 8);
        this.height = jre.lang.JavaMath.imin(4104, top + 6);
        final image : BufferedImage = new BufferedImage(this.width, this.height, BufferedImage.TYPE_INT_ARGB);
        final g : Graphics2D = image.createGraphics();
        var jfin_N68164 : Int = 0; var jfinExc_N68164 : Dynamic = null;
        do {
            try {
            {
            g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
            g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
            for (jforeachN68309 in jre.lang.JavaIterable.of(lines)) {
                var line : GDSwtRichText_Line = jforeachN68309;
                final layout : TextLayout = line.layout;
                final spare : Float = this.width - 8 - layout.getAdvance();
                final x : Float = 2 + ((("center" == style.align) ? spare / 2.0 : (("right" == style.align) ? spare : 0)));
                final position : AffineTransform = AffineTransform.getTranslateInstance(x, line.baseline);
                for (jforeachN68657 in jre.lang.JavaIterable.of(spans)) {
                    var span : GDSwtRichText_Span = jforeachN68657;
                    if (span.shadow < 0 && span.outline < 0) {
                        continue;
                    }
                    final start : Int = jre.lang.JavaMath.max(0, span.begin - line.start);
                    final end : Int = jre.lang.JavaMath.min(layout.getCharacterCount(), span.end - line.start);
                    if (start >= end) {
                        continue;
                    }
                    final glyphs : Shape = layout.getOutline(position);
                    final selection : Shape = position.createTransformedShape(layout.getLogicalHighlightShape(start, end));
                    g.setClip(selection);
                    if (span.shadow >= 0) {
                        final distance : Int = (style.markup ? 2 : style.distance);
                        final angle : Float = (style.markup ? jre.lang.JavaNumber.divide(Math.PI, 4) : ((style.direction) * Math.PI / 180));
                        final shadow : AffineTransform = AffineTransform.getTranslateInstance(distance * Math.cos(angle), distance * Math.sin(angle));
                        g.setColor(new Color(span.shadow));
                        g.fill(shadow.createTransformedShape(glyphs));
                    }
                    if (span.outline >= 0) {
                        g.setColor(new Color(span.outline));
                        g.setStroke(new BasicStroke(cast (jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(1, style.outlineWidth)) *2.0)));
                        g.draw(glyphs);
                    }
                    g.setClip(null);
                }
                layout.draw(g, x, line.baseline);
            }
        }
            } catch (jfinx_N68164 : Dynamic) { jfin_N68164 = 1; jfinExc_N68164 = jfinx_N68164; }
        } while (false);
        {
            g.dispose();
        }
        if (jfin_N68164 == 1) throw jfinExc_N68164;
        this.pixels = ((cast image.getRaster().getDataBuffer() : DataBufferInt)).getData();
    }

}

