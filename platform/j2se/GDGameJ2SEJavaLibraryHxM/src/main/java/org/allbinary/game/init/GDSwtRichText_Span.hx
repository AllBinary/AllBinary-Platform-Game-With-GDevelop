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

@:allow(org.allbinary.game.init) class GDSwtRichText_Span {
    public var begin : Int = 0;
    public var end : Int = 0;
    public var style : Int;
    public var size : Int;
    public var colorField : Int;
    public var outline : Int;
    public var shadow : Int;
    public var spacing : Float;
    public var family : String;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GDSwtRichText_Span);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "GDRichText" : (args[0] == null || Std.isOfType(args[0], GDRichText)))) {
            final base : GDRichText = args[0];
            this._newGDSwtRichText_Span0(base);
        }
        else if (args.length == 1) {
            final source : GDSwtRichText_Span = args[0];
            this._newGDSwtRichText_Span1(source);
        }
    }

    private function _newGDSwtRichText_Span0(base : GDRichText) : Void {
        this.size = base.size;
        this.colorField = base.colorField;
        this.outline = (base.outlineWidth > 0 ? base.outline : -1);
        this.shadow = (base.shadow ? base.shadowColor : -1);
        this.family = base.family;
    }

    private function _newGDSwtRichText_Span1(source : GDSwtRichText_Span) : Void {
        this.style = source.style;
        this.size = source.size;
        this.family = source.family;
        this.colorField = source.colorField;
        this.spacing = jre.lang.JavaNumber.toFloat(source.spacing);
        this.outline = source.outline;
        this.shadow = source.shadow;
    }

    private static function color(value : String) : Int {
        switch (value.toLowerCase()) {
            case switchValue if (switchValue == "red"):
                return 0xff0000;
            case switchValue if (switchValue == "blue"):
                return 0x0000ff;
            case switchValue if (switchValue == "green"):
                return 0x008000;
            case switchValue if (switchValue == "yellow"):
                return 0xffff00;
            case switchValue if (switchValue == "white"):
                return 0xffffff;
            case switchValue if (switchValue == "black"):
                return 0;
            default:
                return GDRichText.rgb(value);
        }
    }

    public function apply(tag : String) : Bool {
        final equal : Int = tag.indexOf(String.fromCharCode("=".code));
        final token : String = (equal < 0 ? tag : tag.substring(0, equal));
        final value : String = tag.substring(equal + 1);
        try {
            switch (token) {
                case switchValue if (switchValue == "b"):
                    this.style |= Font.BOLD;
                    
                case switchValue if (switchValue == "i"):
                    this.style |= Font.ITALIC;
                    
                case switchValue if (switchValue == "color"):
                    this.colorField = GDSwtRichText_Span.color(value);
                    
                case switchValue if (switchValue == "outline"):
                    this.outline = GDSwtRichText_Span.color(value);
                    
                case switchValue if (switchValue == "shadow"):
                    this.shadow = GDSwtRichText_Span.color(value);
                    
                case switchValue if (switchValue == "font"):
                    this.family = (("times".toLowerCase() == value.toLowerCase()) ? "Serif" : value);
                    
                case switchValue if (switchValue == "size"):
                    this.size = jre.lang.JavaMath.min(512, jre.lang.JavaMath.max(1, jre.lang.Integer.parseInt(value)));
                    
                case switchValue if (switchValue == "spacing"):
                    this.spacing = jre.lang.JavaNumber.divide(Std.parseFloat(value), jre.lang.JavaMath.imax(1, this.size));
                    
                default:
                    return false;
            }
            return true;
        } catch (invalid : IllegalArgumentException) {
            return false;
        }
    }

    public function attribute(text : AttributedString) : Void {
        final font : Font = new Font(this.family, this.style, this.size);
        text.addAttribute(TextAttribute.FAMILY, font.getFamily(), this.begin, this.end);
        text.addAttribute(TextAttribute.SIZE, this.size, this.begin, this.end);
        text.addAttribute(TextAttribute.FOREGROUND, new Color(this.colorField), this.begin, this.end);
        if (font.isBold()) {
            text.addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, this.begin, this.end);
        }
        if (font.isItalic()) {
            text.addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, this.begin, this.end);
        }
        if (this.spacing != 0.0) {
            text.addAttribute(TextAttribute.TRACKING, this.spacing, this.begin, this.end);
        }
    }

}

