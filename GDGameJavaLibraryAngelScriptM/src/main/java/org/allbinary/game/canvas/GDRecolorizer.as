// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
class GDRecolorizer : JObjectBase
{
    GDRecolorizer_Rule@[]@ rules_GDRecolorizer;
    GDWorldImage@[]@[]@ sources_GDRecolorizer;
    HashMap@ rendered_GDRecolorizer;

    // Java field initializers run after the super constructor
    void jfields_GDRecolorizer()
    {
    
    
    @this.rendered_GDRecolorizer = HashMap().jinit_HashMap();
    }
    

    GDRecolorizer@ jinit_GDRecolorizer()
    {
        this.jfields_GDRecolorizer();
        @this.rules_GDRecolorizer = array<GDRecolorizer_Rule@>(0);
        @this.sources_GDRecolorizer = GDRecolorizer::jnewArray2_GDWorldImage(0, 0);
        return this;
    }
    

    GDRecolorizer@ jinit_GDRecolorizer(GDRecolorizer@ previous, GDWorldImage@[]@[]@ sources, GDRecolorizer_Rule@ rule)
    {
        this.jfields_GDRecolorizer();
        @this.sources_GDRecolorizer = sources;
        @this.rules_GDRecolorizer = array<GDRecolorizer_Rule@>(int(previous.rules_GDRecolorizer.length()) + 1);
        System::arraycopy(@previous.rules_GDRecolorizer, 0, @this.rules_GDRecolorizer, 0, int(previous.rules_GDRecolorizer.length()));
        @this.rules_GDRecolorizer[int(previous.rules_GDRecolorizer.length())] = rule;
        return this;
    }
    

    GDWorldImage@ frame(int animation, int frame)
    {
        GDWorldImage@[]@ frames = this.sources_GDRecolorizer[Math::max(0, Math::min(animation, int(this.sources_GDRecolorizer.length()) - 1))];
        GDWorldImage@ source = frames[Math::floorMod(frame, int(frames.length()))];
        if (!this.rendered_GDRecolorizer.containsKey(source)) {
            Image@ image = source.getSource();
            int width = image.getWidth();
            int height = image.getHeight();
            int[]@ pixels = array<int>(width * height);
            image.getRGB(pixels, 0, width, 0, 0, width, height);
            GDRecolorizer::apply(pixels, this.rules_GDRecolorizer);
            GDWorldImage@ mapped = GDWorldImage().jinit_GDWorldImage(image);
            mapped.setFrame(pixels);
            this.rendered_GDRecolorizer.put(source, mapped);
        }
        return (cast<GDWorldImage>(this.rendered_GDRecolorizer.get(source)));
    }
}

namespace GDRecolorizer
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDRecolorizer().jinit_GDRecolorizer();
    }

    GDRecolorizer@ jcell_EMPTY;
    GDRecolorizer@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDRecolorizer@ value) property { jclinit(); @jcell_EMPTY = value; }

    GDWorldImage@[]@[]@ jnewArray2_GDWorldImage(int a, int b)
    {
        GDWorldImage@[]@[]@ result = array<GDWorldImage@[]@>(a);
        for (int i = 0; i < a; i++) { @result[i] = array<GDWorldImage@>(b); }
        return result;
    }
    

    void apply(int[]@ pixels, GDRecolorizer_Rule@[]@ rules)
    {
        GDRecolorizer_Hsl@ pixel = GDRecolorizer_Hsl().jinit_GDRecolorizer_Hsl(0);
        for (int i = 0; i < int(pixels.length()); i++) {
            int color = pixels[i];
            if ((color >> 24) == 0) {
                continue;
            }
            pixel.set(color);
            for (int j = int(rules.length()) - 1; j >= 0; j--) {
                if (rules[j].matches(pixel)) {
                    pixels[i] = (color & int(0xff000000)) | rules[j].rgb(pixel);
                    break;
                }
            }
        }
    }
}

class GDRecolorizer_Hsl : JObjectBase
{
    double hue;
    double saturation;
    double lightness;
        

        GDRecolorizer_Hsl@ jinit_GDRecolorizer_Hsl(int color)
        {
            this.set(color);
            return this;
        }
        

        void set(int color)
        {
            double r = double((color >>> 16 & 255)) / 255.0;
            double g = double((color >>> 8 & 255)) / 255.0;
            double b = double((color & 255)) / 255.0;
            double high = Math::max(r, Math::max(g, b));
            double low = Math::min(r, Math::min(g, b));
            double range = high - low;
            this.lightness = (high + low) / 2.0;
            if (range == 0.0) {
                this.hue = 0.0;
                this.saturation = 0.0;
            } else {
                this.saturation = jdiv(((0.5 < this.lightness ? 2.0 - high - low : high + low)), range);
                if (high == r) {
                    this.hue = (range == 0 ? jdiv(range, (g - b)) : (g - b) / range) + double(((g < b ? 6 : 0)));
                } else if (high == g) {
                    this.hue = (range == 0 ? jdiv(range, (b - r)) : (b - r) / range) + 2.0;
                } else {
                    this.hue = (range == 0 ? jdiv(range, (r - g)) : (r - g) / range) + 4.0;
                }
                this.hue /= 6.0;
            }
        }
}

class GDRecolorizer_Rule : JObjectBase
{
    GDRecolorizer_Hsl@ from_Rule;
    GDRecolorizer_Hsl@ to_Rule;
    double hueScope_Rule;
    double saturationScope_Rule;
    double lightnessScope_Rule;
        

        GDRecolorizer_Rule@ jinit_GDRecolorizer_Rule(int from, int to, double hue, double saturation, double lightness)
        {
            @this.from_Rule = GDRecolorizer_Hsl().jinit_GDRecolorizer_Hsl(from);
            @this.to_Rule = GDRecolorizer_Hsl().jinit_GDRecolorizer_Hsl(to);
            this.hueScope_Rule = Math::max(0, hue / 360.0);
            this.saturationScope_Rule = Math::max(0, saturation / 100.0);
            this.lightnessScope_Rule = Math::max(0, lightness / 100.0);
            return this;
        }
        

        bool matches(GDRecolorizer_Hsl@ pixel)
        {
            double difference = GDRecolorizer_Rule::wrap(pixel.hue - this.from_Rule.hue + 0.5) - 0.5;
            return (0.5 <= this.hueScope_Rule || Math::abs(difference) <= this.hueScope_Rule) && Math::abs(pixel.saturation - this.from_Rule.saturation) <= this.saturationScope_Rule && Math::abs(pixel.lightness - this.from_Rule.lightness) <= this.lightnessScope_Rule;
        }
        

        int rgb(GDRecolorizer_Hsl@ pixel)
        {
            double hue = 360 * ((pixel.saturation == 0 ? this.to_Rule.hue : GDRecolorizer_Rule::wrap(pixel.hue - this.from_Rule.hue + this.to_Rule.hue)));
            double saturation = (0.999 < pixel.lightness ? this.to_Rule.saturation : GDRecolorizer_Rule::clamp(pixel.saturation + this.to_Rule.saturation - this.from_Rule.saturation));
            double lightness = GDRecolorizer_Rule::clamp(pixel.lightness + this.to_Rule.lightness - this.from_Rule.lightness);
            auto jo1 = GDInstructionOperands::channel(hue, saturation, lightness, 0) << 16; auto jo2 = jo1 | GDInstructionOperands::channel(hue, saturation, lightness, 8) << 8; return jo2 | GDInstructionOperands::channel(hue, saturation, lightness, 4);
        }
}

namespace GDRecolorizer_Rule
{
        

        double clamp(double value)
        {
            return Math::max(0, Math::min(1, value));
        }
        

        double wrap(double value)
        {
            return value - Math::floor(value);
        }
}

