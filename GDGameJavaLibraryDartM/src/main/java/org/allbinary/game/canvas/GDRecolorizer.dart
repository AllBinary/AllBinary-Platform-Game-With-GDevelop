// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionOperands.dart';

// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
class GDRecolorizer {
    static final GDRecolorizer EMPTY = GDRecolorizer();
    late List<Rule?> rules;
    late List<List<GDWorldImage?>?> sources;
    late HashMap rendered;

    // Java field initializers run after the base constructor
    void initFieldsGDRecolorizer() {
    
    
    this.rendered = HashMap();
    }
    

    GDRecolorizer() {
        this.initFieldsGDRecolorizer();
        this.rules = List<Rule?>.filled(0, null);
        this.sources = List<List<GDWorldImage?>>.generate(0, (_) => List<GDWorldImage?>.filled(0, null));
    }
    

    GDRecolorizer.with3(GDRecolorizer previous, List<List<GDWorldImage?>?> sources, Rule rule) {
        this.initFieldsGDRecolorizer();
        this.sources = sources;
        this.rules = List<Rule?>.filled(jint(previous.rules.length + 1), null);
        JSystem.arraycopy(previous.rules, 0, this.rules, 0, previous.rules.length);
        this.rules[previous.rules.length] = rule;
    }
    

    static void apply(List<int> pixels, List<Rule?> rules) {
        final Hsl pixel = Hsl(0);
        for (int i = 0; i < pixels.length; i++) {
            final int color = pixels[i];
            if ((((color) & 0xFFFFFFFF) >> 24) == 0) {
                continue;
            }
            pixel.set(color);
            for (int j = rules.length - 1; j >= 0; j--) {
                if (rules[j]!.matches(pixel)) {
                    pixels[i] = (color & -16777216) | rules[j]!.rgb(pixel);
                    break;
                }
            }
        }
    }
    

    GDWorldImage frame(int animation, int frame) {
        final List<GDWorldImage?> frames = this.sources[JMath.maxInt(0, JMath.minInt(animation, this.sources.length - 1))]!;
        final GDWorldImage source = frames[JMath.floorMod(frame, frames.length)]!;
        if (!this.rendered.containsKey(source)) {
            final dynamic image = source.getSource();
            final int width = image.getWidth();
            final int height = image.getHeight();
            final List<int> pixels = jTagJavaArray('INT', List<int>.filled(jint(width * height), 0));
            image.getRGB(pixels, 0, width, 0, 0, width, height);
            GDRecolorizer.apply(pixels, this.rules);
            final GDWorldImage mapped = GDWorldImage.with1_2(image);
            mapped.setFrame(pixels);
            this.rendered.put(source, mapped);
        }
        return this.rendered.get(source);
    }
}

class Hsl {
    double hue = 0.0;
    double saturation = 0.0;
    double lightness = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsHsl() {
        this.hue = 0.0;
        this.saturation = 0.0;
        this.lightness = 0.0;
    }
        

        Hsl(int color) {
            this.initFieldsHsl();
            this.set(color);
        }
        

        void set(int color) {
            final double r = ((color >> 16 & 255)).toDouble() / 255.0;
            final double g = ((color >> 8 & 255)).toDouble() / 255.0;
            final double b = ((color & 255)).toDouble() / 255.0;
            final double high = JMath.maxDouble(r, JMath.maxDouble(g, b));
            final double low = JMath.minDouble(r, JMath.minDouble(g, b));
            final double range = high - low;
            this.lightness = (high + low) / 2.0;
            if (range == 0.0) {
                this.hue = 0.0;
                this.saturation = 0.0;
            } else {
                this.saturation = range / ((this.lightness > 0.5 ? 2.0 - high - low : high + low));
                if (high == r) {
                    this.hue = (g - b) / range + (((g < b ? 6 : 0))).toDouble();
                } else if (high == g) {
                    this.hue = (b - r) / range + 2.0;
                } else {
                    this.hue = (r - g) / range + 4.0;
                }
                this.hue /= 6.0;
            }
        }
}

class Rule {
    late Hsl from;
    late Hsl to;
    double hueScope = 0.0;
    double saturationScope = 0.0;
    double lightnessScope = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsRule() {
        
        
        
        
        
    }
        

        Rule(int from, int to, double hue, double saturation, double lightness) {
            this.initFieldsRule();
            this.from = Hsl(from);
            this.to = Hsl(to);
            this.hueScope = JMath.maxDouble(0.0, hue / 360.0);
            this.saturationScope = JMath.maxDouble(0.0, saturation / 100.0);
            this.lightnessScope = JMath.maxDouble(0.0, lightness / 100.0);
        }
        

        static double clamp(double value) {
            return JMath.maxDouble(0.0, JMath.minDouble(1.0, value));
        }
        

        static double wrap(double value) {
            return value - JMath.floor(value);
        }
        

        bool matches(Hsl pixel) {
            final double difference = Rule.wrap(pixel.hue - this.from.hue + 0.5) - 0.5;
            return (this.hueScope >= 0.5 || (difference).abs() <= this.hueScope) && (pixel.saturation - this.from.saturation).abs() <= this.saturationScope && (pixel.lightness - this.from.lightness).abs() <= this.lightnessScope;
        }
        

        int rgb(dynamic pixel) {
            final double hue = 360.0 * ((pixel.saturation == 0.0 ? this.to.hue : Rule.wrap(pixel.hue - this.from.hue + this.to.hue)));
            final double saturation = (pixel.lightness > 0.999 ? this.to.saturation : Rule.clamp(pixel.saturation + this.to.saturation - this.from.saturation));
            final double lightness = Rule.clamp(pixel.lightness + this.to.lightness - this.from.lightness);
            return jint(GDInstructionOperands.channel(hue, saturation, lightness, 0) << 16 | GDInstructionOperands.channel(hue, saturation, lightness, 8) << 8 | GDInstructionOperands.channel(hue, saturation, lightness, 4));
        }
}

