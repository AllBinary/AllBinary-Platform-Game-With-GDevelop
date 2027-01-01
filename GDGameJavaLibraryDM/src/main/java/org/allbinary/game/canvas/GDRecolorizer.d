// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDRecolorizer;

import jall;
static import java_util_HashMap;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_GDWorldImage;
static import org_allbinary_game_canvas_GDInstructionOperands;

//Recolor each source texture independently. Later matches take precedence, without changing the shared asset.
final class GDRecolorizer : JObjectBase
{
    alias HashMap = java_util_HashMap.HashMap;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    alias GDInstructionOperands = org_allbinary_game_canvas_GDInstructionOperands.GDInstructionOperands;
    private GDRecolorizer.Rule[] rules; alias rules_jfield = rules;
    private GDWorldImage[][] sources; alias sources_jfield = sources;
    private HashMap rendered; alias rendered_jfield = rendered;
    private static __gshared GDRecolorizer jcell_EMPTY;
    static ref GDRecolorizer EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDRecolorizer();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDRecolorizer()
{
    this.rendered = new HashMap();
}
    

    this()
    {
        this.jfields_GDRecolorizer();
        this.rules = jnewArray!(GDRecolorizer.Rule[])(0);
        this.sources = jnewArray!(GDWorldImage[][])(0, 0);
    }
    

    this(GDRecolorizer previous, GDWorldImage[][] sources, GDRecolorizer.Rule rule)
    {
        this.jfields_GDRecolorizer();
        this.sources = sources;
        this.rules = jnewArray!(GDRecolorizer.Rule[])(cast(int) previous.rules.length + 1);
        System.arraycopy(previous.rules, 0, this.rules, 0, cast(int) previous.rules.length);
        this.rules[cast(int) previous.rules.length] = rule;
    }
    

    static void apply(int[] pixels, GDRecolorizer.Rule[] rules)
    {
        GDRecolorizer.Hsl pixel = new GDRecolorizer.Hsl(0);
        for (int i = 0; i < cast(int) pixels.length; i++) {
            int color = pixels[i];
            if ((color >>> 24) == 0) {
                continue;
            }
            pixel.set(color);
            for (int j = cast(int) rules.length - 1; j >= 0; j--) {
                if (rules[j].matches(pixel)) {
                    pixels[i] = (color & cast(int) 0xff000000) | rules[j].rgb(pixel);
                    break;
                }
            }
        }
    }
    

    GDWorldImage frame(int animation, int frame)
    {
        GDWorldImage[] frames = this.sources[Math.max(0, Math.min(animation, cast(int) this.sources.length - 1))];
        GDWorldImage source = frames[Math.floorMod(frame, cast(int) frames.length)];
        if (!this.rendered.containsKey(source)) {
            Image image = source.getSource();
            int width = image.getWidth();
            int height = image.getHeight();
            int[] pixels = jnewArray!(int[])(width * height);
            image.getRGB(pixels, 0, width, 0, 0, width, height);
            GDRecolorizer.apply(pixels, this.rules);
            GDWorldImage mapped = new GDWorldImage(image);
            mapped.setFrame(pixels);
            this.rendered.put(source, mapped);
        }
        return (jcast!(GDWorldImage)(this.rendered.get(source)));
    }

    static final class Hsl : JObjectBase
    {
        double hue = 0; alias hue_jfield = hue;
        double saturation = 0; alias saturation_jfield = saturation;
        double lightness = 0; alias lightness_jfield = lightness;
        

        this(int color)
        {
            this.set(color);
        }
        

        void set(int color)
        {
            double r = cast(double) ((color >> 16 & 255)) / 255.0;
            double g = cast(double) ((color >> 8 & 255)) / 255.0;
            double b = cast(double) ((color & 255)) / 255.0;
            double high = Math.max(r, Math.max(g, b));
            double low = Math.min(r, Math.min(g, b));
            double range = high - low;
            this.lightness = (high + low) / 2.0;
            if (range == 0.0) {
                this.hue = 0.0;
                this.saturation = 0.0;
            } else {
                this.saturation = range / ((this.lightness > 0.5 ? 2.0 - high - low : high + low));
                if (high == r) {
                    this.hue = (g - b) / range + cast(double) (((g < b ? 6 : 0)));
                } else if (high == g) {
                    this.hue = (b - r) / range + 2.0;
                } else {
                    this.hue = (r - g) / range + 4.0;
                }
                this.hue /= 6;
            }
        }
    }

    static final class Rule : JObjectBase
    {
        private GDRecolorizer.Hsl from; alias from_jfield = from;
        private GDRecolorizer.Hsl to; alias to_jfield = to;
        private double hueScope = 0; alias hueScope_jfield = hueScope;
        private double saturationScope = 0; alias saturationScope_jfield = saturationScope;
        private double lightnessScope = 0; alias lightnessScope_jfield = lightnessScope;
        

        this(int from, int to, double hue, double saturation, double lightness)
        {
            this.from = new GDRecolorizer.Hsl(from);
            this.to = new GDRecolorizer.Hsl(to);
            this.hueScope = Math.max(0, hue / 360.0);
            this.saturationScope = Math.max(0, saturation / 100.0);
            this.lightnessScope = Math.max(0, lightness / 100.0);
        }
        

        static double clamp(double value)
        {
            return Math.max(0, Math.min(1, value));
        }
        

        static double wrap(double value)
        {
            return value - Math.floor(value);
        }
        

        bool matches(GDRecolorizer.Hsl pixel)
        {
            double difference = GDRecolorizer.Rule.wrap(pixel.hue - this.from.hue + 0.5) - 0.5;
            return (this.hueScope >= 0.5 || Math.abs(difference) <= this.hueScope) && Math.abs(pixel.saturation - this.from.saturation) <= this.saturationScope && Math.abs(pixel.lightness - this.from.lightness) <= this.lightnessScope;
        }
        

        int rgb(GDRecolorizer.Hsl pixel)
        {
            double hue = 360 * ((pixel.saturation == 0 ? this.to.hue : GDRecolorizer.Rule.wrap(pixel.hue - this.from.hue + this.to.hue)));
            double saturation = (pixel.lightness > 0.999 ? this.to.saturation : GDRecolorizer.Rule.clamp(pixel.saturation + this.to.saturation - this.from.saturation));
            double lightness = GDRecolorizer.Rule.clamp(pixel.lightness + this.to.lightness - this.from.lightness);
            return GDInstructionOperands.channel(hue, saturation, lightness, 0) << 16 | GDInstructionOperands.channel(hue, saturation, lightness, 8) << 8 | GDInstructionOperands.channel(hue, saturation, lightness, 4);
        }
    }
}

