// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Image = javax.microedition.lcdui.Image;
using GDWorldImage = org.allbinary.game.layer.GDWorldImage;

namespace org.allbinary.game.canvas;

// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
public class GDRecolorizer
{
    public static readonly GDRecolorizer EMPTY = new GDRecolorizer();
    private readonly Rule[] rules;
    private readonly GDWorldImage[][] sources;
    private readonly HashMap<GDWorldImage, GDWorldImage> rendered = new HashMap<GDWorldImage, GDWorldImage>();
    private GDRecolorizer()
    {
        this.rules = new Rule[0];
        this.sources = JavaOps.array2<GDWorldImage>(0, 0);
    }

    public GDRecolorizer(GDRecolorizer previous, GDWorldImage[][] sources, Rule rule)
    {
        this.sources = sources;
        this.rules = new Rule[previous.rules.Length + 1];
        Array.Copy((Array) previous.rules, 0, (Array) this.rules, 0, previous.rules.Length);
        this.rules[previous.rules.Length] = rule;
    }

    public class Hsl
    {
        public double hue = 0.0;
        public double saturation = 0.0;
        public double lightness = 0.0;
        public Hsl(int color)
        {
            this.set(color);
        }

        public virtual void set(int color)
        {
            double r = ((double) (color >> 16 & 255)) / 255.0;
            double g = ((double) (color >> 8 & 255)) / 255.0;
            double b = ((double) (color & 255)) / 255.0;
            double high = Math.Max(r, Math.Max(g, b));
            double low = Math.Min(r, Math.Min(g, b));
            double range = high - low;
            this.lightness = (high + low) / 2.0;
            if (range == 0.0) {
                this.hue = 0.0;
                this.saturation = 0.0;
            } else {
                this.saturation = range / ((this.lightness > 0.5 ? 2.0 - high - low : high + low));
                if (high == r) {
                    this.hue = (g - b) / range + ((double) ((g < b ? 6 : 0)));
                } else if (high == g) {
                    this.hue = (b - r) / range + 2.0;
                } else {
                    this.hue = (r - g) / range + 4.0;
                }
                this.hue /= 6;
            }
        }

    }
    public class Rule
    {
        internal readonly Hsl from;
        internal readonly Hsl to;
        internal readonly double hueScope;
        internal readonly double saturationScope;
        internal readonly double lightnessScope;
        public Rule(int from, int to, double hue, double saturation, double lightness)
        {
            this.from = new Hsl(from);
            this.to = new Hsl(to);
            this.hueScope = Math.Max(0, hue / 360.0);
            this.saturationScope = Math.Max(0, saturation / 100.0);
            this.lightnessScope = Math.Max(0, lightness / 100.0);
        }

        internal static double clamp(double value)
        {
            return Math.Max(0, Math.Min(1, value));
        }

        internal static double wrap(double value)
        {
            return value - Math.Floor(value);
        }

        public virtual bool matches(Hsl pixel)
        {
            double difference = Rule.wrap(pixel.hue - this.from.hue + 0.5) - 0.5;
            return (this.hueScope >= 0.5 || JavaOps.abs(difference) <= this.hueScope) && JavaOps.abs(pixel.saturation - this.from.saturation) <= this.saturationScope && JavaOps.abs(pixel.lightness - this.from.lightness) <= this.lightnessScope;
        }

        public virtual int rgb(Hsl pixel)
        {
            double hue = 360 * ((pixel.saturation == 0 ? this.to.hue : Rule.wrap(JavaOps.plus(pixel.hue - this.from.hue, this.to.hue))));
            double saturation = (pixel.lightness > 0.999 ? this.to.saturation : Rule.clamp(pixel.saturation + this.to.saturation - this.from.saturation));
            double lightness = Rule.clamp(pixel.lightness + this.to.lightness - this.from.lightness);
            return GDInstructionOperands.channel(hue, saturation, lightness, 0) << 16 | GDInstructionOperands.channel(hue, saturation, lightness, 8) << 8 | GDInstructionOperands.channel(hue, saturation, lightness, 4);
        }

    }
    public static void apply(int[] pixels, Rule[] rules)
    {
        Hsl pixel = new Hsl(0);
        for (int i = 0; i < pixels.Length; i++) {
            int color = pixels[i];
            if ((color >>> 24) == 0) {
                continue;
            }
            pixel.set(color);
            for (int j = rules.Length - 1; j >= 0; j--) {
                if (rules[j].matches(pixel)) {
                    pixels[i] = (color & unchecked((int) 0xff000000)) | rules[j].rgb(pixel);
                    break;
                }
            }
        }
    }

    public virtual GDWorldImage frame(int animation, int frame)
    {
        GDWorldImage[] frames = this.sources[Math.Max(0, Math.Min(animation, this.sources.Length - 1))];
        GDWorldImage source = frames[global::java.lang.JavaMath.floorMod(frame, frames.Length)];
        if (!this.rendered.containsKey(source)) {
            Image image = source.getSource();
            int width = image.getWidth();
            int height = image.getHeight();
            int[] pixels = new int[width * height];
            image.getRGB(pixels, 0, width, 0, 0, width, height);
            GDRecolorizer.apply(pixels, this.rules);
            GDWorldImage mapped = new GDWorldImage(image);
            mapped.setFrame(pixels);
            this.rendered.put(source, mapped);
        }
        return this.rendered.get(source);
    }

}

