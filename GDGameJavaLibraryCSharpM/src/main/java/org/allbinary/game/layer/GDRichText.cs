// Generated Code Do Not Modify

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;

namespace org.allbinary.game.layer;

// Text properties used by BBText and label-effect events. 
public class GDRichText
{
    public class Renderer
    {
        public virtual bool paint(GDRichText style, Graphics graphics, GDGameLayer layer, int x, int y)
        {
            return false;
        }

    }
    public static readonly GDRichText NONE = new GDRichText();
    private static Renderer renderer = new Renderer();
    public static void install(Renderer renderer)
    {
        GDRichText.renderer = renderer;
    }

    public bool markup = false;
    public string family = "Arial";
    public string align = "left";
    public int size = 24;
    public double fontScale = 1.0;
    public double fontPixels = 24.0;
    public double naturalWrap = 0.0;
    public virtual void refreshDimensions()
    {
        this.size = Math.Max(1, ((int) global::java.lang.JavaMath.round(this.fontPixels * this.fontScale)));
        this.wrap = Math.Max(0, ((int) global::java.lang.JavaMath.round(this.naturalWrap * this.fontScale)));
    }

    public int wrap = 0;
    public int color = 0xffffff;
    public int outline = 0;
    public int outlineWidth = 0;
    public bool shadow = false;
    public int shadowColor = 0;
    public int distance = 0;
    public double direction = 0.0;
    public int drawnLines = 0;
    public int drawnStyles = 0;
    public virtual void configure(string font, string alignment, int fontSize, int color, int width)
    {
        this.markup = true;
        this.family = font;
        this.align = alignment;
        this.size = fontSize;
        this.fontPixels = ((double) fontSize);
        this.naturalWrap = ((double) width);
        this.color = color;
        this.wrap = width;
    }

    public virtual void configureOutlined(string alignment, int fontSize, int color, int width, string strokeColor, int strokeWidth)
    {
        this.configure(this.family, alignment, fontSize, color, width);
        this.markup = false;
        this.outline = GDRichText.rgb(strokeColor);
        this.outlineWidth = strokeWidth;
    }

    public static int rgb(string value)
    {
        if (value.startsWith("#")) {
            return JavaOps.parseInt(value.Substring(1), 16);
        }
        int first = value.indexOf(';');
        int last = value.lastIndexOf(';');
        if (first <= 0 || first == last) {
            throw new ArgumentException(value);
        }
        return (JavaOps.parseInt(value.Substring(0, (first) - (0))) << 16) | (JavaOps.parseInt(value.Substring(first + 1, (last) - (first + 1))) << 8) | JavaOps.parseInt(value.Substring(last + 1));
    }

    public virtual bool paint(Graphics graphics, GDGameLayer layer, int x, int y)
    {
        return GDRichText.renderer.paint(this, graphics, layer, x, y);
    }

}

