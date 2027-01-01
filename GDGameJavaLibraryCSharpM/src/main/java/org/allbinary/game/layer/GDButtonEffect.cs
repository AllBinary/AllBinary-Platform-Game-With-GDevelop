// Generated Code Do Not Modify

using System;
using System.Linq;
using Graphics = javax.microedition.lcdui.Graphics;
using Image = javax.microedition.lcdui.Image;

namespace org.allbinary.game.layer;

// State transitions for built-in sprite button effects with a single idle frame. 
public class GDButtonEffect
{
    public static readonly GDButtonEffect EMPTY = new GDButtonEffect();
    private string mode = "";
    private string state = "";
    private string targetField = "";
    private string easing = "";
    private long start = 0L;
    private long duration = 0L;
    private double from = 0.0;
    private double to = 0.0;
    private double valueField = 0.0;
    private int colorField = 0xffffff;
    private int fromColor = 0;
    private int toColor = 0;
    private int[] source = new int[0];
    private int[] output = new int[0];
    private int width;
    private int height;
    private int drawWidth = 0;
    private int drawHeight = 0;
    private int thickness;
    private int edge = 0;
    private bool outlined = false;
    private int[] outline = new int[0];
    private GDButtonEffect()
    {
    }

    public GDButtonEffect(string mode, string asset, int thickness, string outline)
    {
        this.mode = mode;
        this.thickness = thickness;
        if (!(outline.Length == 0)) {
            this.edge = GDRichText.rgb(outline);
        }
        if (mode.endsWith("ButtonAnimationName") || mode.endsWith("ButtonAngleTween")) {
            return;
        }
        Image image = GDWorldImage.load(asset);
        this.width = image.getWidth();
        this.height = image.getHeight();
        this.source = new int[this.width * this.height];
        image.getRGB(this.source, 0, this.width, 0, 0, this.width, this.height);
    }

    public virtual string target()
    {
        return this.targetField;
    }

    public virtual double value()
    {
        return this.valueField;
    }

    public virtual int color()
    {
        return this.colorField;
    }

    private double ease(double t)
    {
        if ("easeOutQuad".Equals(this.easing)) {
            return t * (2.0 - t);
        }
        if ("easeInOutQuad".Equals(this.easing)) {
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        }
        if ("easeOutBounce".Equals(this.easing)) {
            if (t < 1.0 / 2.75) {
                return 7.5625 * t * t;
            }
            double shift = (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625));
            double bump = t - shift / 2.75;
            return 7.5625 * bump * bump + ((shift == 1.5 ? 0.75 : (shift == 2.25 ? 0.9375 : 0.984375)));
        }
        return t;
    }

    // throws Exception
    public virtual void update(GDGameLayer layer, string next, string requested, long now, string easing, long millis)
    {
        bool changed = !next.Equals(this.state);
        if (changed) {
            this.duration = ((this.state.Length == 0) ? 0 : millis);
            this.state = next;
            this.start = now;
            this.easing = easing;
            this.targetField = requested;
            if (this.mode.endsWith("ButtonAnimationName")) {
                if (!(requested.Length == 0) && layer.gdObject.setAnimation(layer.gdObject.getAnimation(requested))) {
                    layer.resetAnimation();
                }
                return;
            }
            if (this.mode.endsWith("ButtonColorTintTween")) {
                this.fromColor = this.colorField;
                this.toColor = GDRichText.rgb(requested);
            } else if (!this.mode.endsWith("ButtonObjectEffects")) {
                this.from = this.valueField;
                this.to = JavaOps.parseDouble(requested);
            }
        } else if (this.duration == 0L) {
            return;
        }
        long elapsed = Math.Max(0, now - this.start);
        if (elapsed >= this.duration) {
            this.duration = 0L;
        }
        double progress = (this.duration == 0L ? 1 : this.ease(((double) elapsed) / ((double) this.duration)));
        this.valueField = this.from + (this.to - this.from) * progress;
        if (this.mode.endsWith("ButtonAngleTween")) {
            layer.gdObject.setAngle(((short) global::java.lang.JavaMath.round(this.valueField)), layer);
            return;
        }
        if (this.mode.endsWith("ButtonScaleTween")) {
            layer.gdObject.scaleX = ((float) this.valueField);
            layer.gdObject.scaleY = ((float) this.valueField);
        }
        if (this.mode.endsWith("ButtonColorTintTween")) {
            this.colorField = 0;
            for (int shift = 0; shift <= 16; shift += 8) {
                int a = (this.fromColor >>> shift) & 255;
                int b = (this.toColor >>> shift) & 255;
                this.colorField |= ((int) global::java.lang.JavaMath.round(((double) a) + ((double) (b - a)) * progress)) << shift;
            }
        }
        this.rasterize(layer);
    }

    private void rasterize(GDGameLayer layer)
    {
        if (this.source.Length == 0) {
            return;
        }
        bool scale = this.mode.endsWith("ButtonScaleTween");
        this.drawWidth = Math.Max(1, (scale ? ((int) global::java.lang.JavaMath.round(((double) this.width) * this.valueField)) : layer.gdObject.width));
        this.drawHeight = Math.Max(1, (scale ? ((int) global::java.lang.JavaMath.round(((double) this.height) * this.valueField)) : layer.gdObject.height));
        int count = this.drawWidth * this.drawHeight;
        if (this.output.Length < count) {
            this.output = new int[count];
        }
        bool grey = "BlackAndWhite".Equals(this.targetField);
        double brightness = (this.mode.endsWith("ButtonObjectEffectTween") ? this.valueField : 1);
        double red = ((double) (this.colorField >> 16 & 255)) * brightness / 255.0;
        double green = ((double) (this.colorField >> 8 & 255)) * brightness / 255.0;
        double blue = ((double) (this.colorField & 255)) * brightness / 255.0;
        for (int y = 0; y < this.drawHeight; y++) {
            int row = (JavaOps.div(y * this.height, this.drawHeight)) * this.width;
            for (int x = 0; x < this.drawWidth; x++) {
                int px = this.source[row + JavaOps.div(x * this.width, this.drawWidth)];
                int r = Math.Min(255, ((int) (((double) (px >> 16 & 255)) * red)));
                int g = Math.Min(255, ((int) (((double) (px >> 8 & 255)) * green)));
                int b = Math.Min(255, ((int) (((double) (px & 255)) * blue)));
                int rgb = (grey ? ((r * 299 + g * 587 + b * 114) / 1000) * 0x010101 : r << 16 | g << 8 | b);
                this.output[y * this.drawWidth + x] = (px & unchecked((int) 0xff000000)) | rgb;
            }
        }
        this.outlined = "Outline".Equals(this.targetField);
        if (this.outlined) {
            if (this.outline.Length != count) {
                this.outline = new int[count];
            }
            for (int i = 0; i < count; i++) {
                this.outline[i] = (this.output[i] & unchecked((int) 0xff000000)) | this.edge;
            }
        }
    }

    public virtual bool paint(Graphics graphics, int x, int y)
    {
        if (this.output.Length == 0) {
            return false;
        }
        if (this.outlined) {
            for (int step = 0; step < 16; step++) {
                int dx = ((int) global::java.lang.JavaMath.round(this.thickness * Math.Cos(step * Math.PI / 8)));
                int dy = ((int) global::java.lang.JavaMath.round(this.thickness * Math.Sin(step * Math.PI / 8)));
                graphics.drawRGB(this.outline, 0, this.drawWidth, x + dx, y + dy, this.drawWidth, this.drawHeight, true);
            }
        }
        graphics.drawRGB(this.output, 0, this.drawWidth, x, y, this.drawWidth, this.drawHeight, true);
        return true;
    }

}

