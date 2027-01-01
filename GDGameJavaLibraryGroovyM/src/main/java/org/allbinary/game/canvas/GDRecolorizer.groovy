/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.HashMap;
import javax.microedition.lcdui.Image;
import org.allbinary.game.layer.GDWorldImage;

/** Recolor each source texture independently. Later matches take precedence, without changing the shared asset. */
@groovy.transform.CompileStatic
public final class GDRecolorizer {
    public static final GDRecolorizer EMPTY = new GDRecolorizer();

    private final Rule[] rules;

    private final GDWorldImage[][] sources;

    private final HashMap<GDWorldImage, GDWorldImage> rendered = new HashMap<>();

    private GDRecolorizer() {
        this.@rules = new Rule[0];
        this.@sources = new GDWorldImage[0][0];
    }

    GDRecolorizer(final GDRecolorizer previous, final GDWorldImage[][] sources, final Rule rule) {
        this.@sources = sources;
        this.@rules = new Rule[previous.@rules.length + 1];
        System.arraycopy(previous.@rules, 0, this.rules, 0, previous.@rules.length);
        this.rules[previous.@rules.length] = rule;
    }

    static final class Hsl {
        @groovy.transform.PackageScope double hue;

        @groovy.transform.PackageScope double saturation;

        @groovy.transform.PackageScope double lightness;

        Hsl(final int color) {
            this.set(color);
        }

        @groovy.transform.PackageScope void set(final int color) {
            final double r = (color >> 16 & 255) / 255.0d;
            final double g = (color >> 8 & 255) / 255.0d;
            final double b = (color & 255) / 255.0d;
            final double high = Math.max(r, Math.max(g, b));
            final double low = Math.min(r, Math.min(g, b));
            final double range = high - low;
            this.@lightness = (high + low) / 2;
            if (range == 0) {
                this.@hue = 0;
                this.@saturation = 0;
            } else {
                this.@saturation = range / (this.lightness > 0.5d ? 2 - high - low : high + low);
                if (high == r) {
                    this.@hue = (g - b) / range + (g < b ? 6 : 0);
                } else if (high == g) {
                    this.@hue = (b - r) / range + 2;
                } else {
                    this.@hue = (r - g) / range + 4;
                }
                this.@hue /= 6;
            }
        }

    }

    static final class Rule {
        private final Hsl from;

        private final Hsl to;

        private final double hueScope;

        private final double saturationScope;

        private final double lightnessScope;

        Rule(final int from, final int to, final double hue, final double saturation, final double lightness) {
            this.@from = new Hsl(from);
            this.@to = new Hsl(to);
            this.@hueScope = Math.max(0, hue / 360);
            this.@saturationScope = Math.max(0, saturation / 100);
            this.@lightnessScope = Math.max(0, lightness / 100);
        }

        private static double clamp(final double value) {
            return Math.max(0, Math.min(1, value));
        }

        private static double wrap(final double value) {
            return value - Math.floor(value);
        }

        @groovy.transform.PackageScope boolean matches(final Hsl pixel) {
            final double difference = Rule.wrap(pixel.@hue - this.from.@hue + 0.5d) - 0.5d;
            return (this.hueScope >= 0.5d || Math.abs(difference) <= this.hueScope) && Math.abs(pixel.@saturation - this.from.@saturation) <= this.saturationScope && Math.abs(pixel.@lightness - this.from.@lightness) <= this.lightnessScope;
        }

        @groovy.transform.PackageScope int rgb(final Hsl pixel) {
            final double hue = 360 * (pixel.@saturation == 0 ? this.to.@hue : Rule.wrap(pixel.@hue - this.from.@hue + this.to.@hue));
            final double saturation = pixel.@lightness > 0.999d ? this.to.@saturation : Rule.clamp(pixel.@saturation + this.to.@saturation - this.from.@saturation);
            final double lightness = Rule.clamp(pixel.@lightness + this.to.@lightness - this.from.@lightness);
            return GDInstructionOperands.channel(hue, saturation, lightness, 0) << 16 | GDInstructionOperands.channel(hue, saturation, lightness, 8) << 8 | GDInstructionOperands.channel(hue, saturation, lightness, 4);
        }

    }

    @groovy.transform.PackageScope static void apply(final int[] pixels, final Rule[] rules) {
        final Hsl pixel = new Hsl(0);
        for (int i = 0; i < pixels.length; i++) {
            final int color = pixels[i];
            if ((color >>> 24) == 0) {
                continue;
            }
            pixel.set(color);
            for (int j = rules.length - 1; j >= 0; j--) {
                if (rules[j].matches(pixel)) {
                    pixels[i] = (color & ((int) 0xff000000L)) | rules[j].rgb(pixel);
                    break;
                }
            }
        }
    }

    public GDWorldImage frame(final int animation, final int frame) {
        final GDWorldImage[] frames = this.sources[Math.max(0, Math.min(animation, this.sources.length - 1))];
        final GDWorldImage source = frames[Math.floorMod(frame, frames.length)];
        if (!this.rendered.containsKey(source)) {
            final Image image = source.getSource();
            final int width = image.getWidth();
            final int height = image.getHeight();
            final int[] pixels = new int[width * height];
            image.getRGB(pixels, 0, width, 0, 0, width, height);
            GDRecolorizer.apply(pixels, this.rules);
            final GDWorldImage mapped = new GDWorldImage(image);
            mapped.setFrame(pixels);
            this.rendered.put(source, mapped);
        }
        return this.rendered.get(source);
    }

}


