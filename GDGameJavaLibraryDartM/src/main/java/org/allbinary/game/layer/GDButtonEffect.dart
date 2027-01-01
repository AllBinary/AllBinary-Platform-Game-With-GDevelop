// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRichText.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

// State transitions for built-in sprite button effects with a single idle frame. 
class GDButtonEffect {
    static final GDButtonEffect EMPTY = GDButtonEffect();
    late String mode;
    late String state;
    late String target_jfield;
    late String easing;
    int start = 0;
    int duration = 0;
    double from = 0.0;
    double to = 0.0;
    double value_jfield = 0.0;
    int color_jfield = 0;
    int fromColor = 0;
    int toColor = 0;
    late List<int> source;
    late List<int> output;
    int width = 0;
    int height = 0;
    int drawWidth = 0;
    int drawHeight = 0;
    int thickness = 0;
    int edge = 0;
    bool outlined = false;
    late List<int> outline;

    // Java field initializers run after the base constructor
    void initFieldsGDButtonEffect() {
    this.mode = "";
    this.state = "";
    this.target_jfield = "";
    this.easing = "";
    this.start = 0;
    this.duration = 0;
    this.from = 0.0;
    this.to = 0.0;
    this.value_jfield = 0.0;
    this.color_jfield = 0xffffff;
    this.fromColor = 0;
    this.toColor = 0;
    this.source = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.output = jTagJavaArray('INT', List<int>.filled(0, 0));
    
    
    this.drawWidth = 0;
    this.drawHeight = 0;
    
    this.edge = 0;
    this.outlined = false;
    this.outline = jTagJavaArray('INT', List<int>.filled(0, 0));
    }
    

    GDButtonEffect() {
        this.initFieldsGDButtonEffect();
    }
    

    GDButtonEffect.with4(String mode, String asset, int thickness, String outline) {
        this.initFieldsGDButtonEffect();
        this.mode = mode;
        this.thickness = thickness;
        if (!outline.isEmpty) {
            this.edge = GDRichText.rgb(outline);
        }
        if (mode.endsWith("ButtonAnimationName") || mode.endsWith("ButtonAngleTween")) {
            return;
        }
        final Image image = GDWorldImage.load(asset);
        this.width = image.getWidth();
        this.height = image.getHeight();
        this.source = jTagJavaArray('INT', List<int>.filled(jint(this.width * this.height), 0));
        image.getRGB(this.source, 0, this.width, 0, 0, this.width, this.height);
    }
    

    String target() {
        return this.target_jfield;
    }
    

    double value() {
        return this.value_jfield;
    }
    

    int color() {
        return this.color_jfield;
    }
    

    double ease(double t) {
        if (("easeOutQuad" == this.easing)) {
            return t * (2.0 - t);
        }
        if (("easeInOutQuad" == this.easing)) {
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        }
        if (("easeOutBounce" == this.easing)) {
            if (t < 1.0 / 2.75) {
                return 7.5625 * t * t;
            }
            final double shift = (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625));
            final double bump = t - shift / 2.75;
            return 7.5625 * bump * bump + ((shift == 1.5 ? 0.75 : (shift == 2.25 ? 0.9375 : 0.984375)));
        }
        return t;
    }
    

    void update(GDGameLayer layer, String next, String requested, int now, String easing, int millis) {
        final bool changed = !(next == this.state);
        if (changed) {
            this.duration = (this.state.isEmpty ? 0 : millis);
            this.state = next;
            this.start = now;
            this.easing = easing;
            this.target_jfield = requested;
            if (this.mode.endsWith("ButtonAnimationName")) {
                if (!requested.isEmpty && layer.gdObject.setAnimation(layer.gdObject.getAnimation(requested))) {
                    layer.resetAnimation();
                }
                return;
            }
            if (this.mode.endsWith("ButtonColorTintTween")) {
                this.fromColor = this.color_jfield;
                this.toColor = GDRichText.rgb(requested);
            } else if (!this.mode.endsWith("ButtonObjectEffects")) {
                this.from = this.value_jfield;
                this.to = Double.parseDouble(requested);
            }
        } else if (this.duration == 0) {
            return;
        }
        final int elapsed = JMath.maxInt(0, now - this.start);
        if (elapsed >= this.duration) {
            this.duration = 0;
        }
        final double progress = (this.duration == 0 ? 1.0 : this.ease((elapsed).toDouble() / (this.duration).toDouble()));
        this.value_jfield = this.from + (this.to - this.from) * progress;
        if (this.mode.endsWith("ButtonAngleTween")) {
            layer.gdObject.setAngle(jshort(JMath.round(this.value_jfield)), layer);
            return;
        }
        if (this.mode.endsWith("ButtonScaleTween")) {
            layer.gdObject.scaleX = jfloat(this.value_jfield);
            layer.gdObject.scaleY = jfloat(this.value_jfield);
        }
        if (this.mode.endsWith("ButtonColorTintTween")) {
            this.color_jfield = 0;
            for (int shift = 0; shift <= 16; shift = jint(shift + 8)) {
                final int a = (((this.fromColor) & 0xFFFFFFFF) >> shift) & 255;
                final int b = (((this.toColor) & 0xFFFFFFFF) >> shift) & 255;
                this.color_jfield |= jint(jint(JMath.round((a).toDouble() + ((b - a)).toDouble() * progress)) << shift);
            }
        }
        this.rasterize(layer);
    }
    

    void rasterize(GDGameLayer layer) {
        if (this.source.length == 0) {
            return;
        }
        final bool scale = this.mode.endsWith("ButtonScaleTween");
        this.drawWidth = JMath.maxInt(1, (scale ? jint(JMath.round((this.width).toDouble() * this.value_jfield)) : layer.gdObject.width));
        this.drawHeight = JMath.maxInt(1, (scale ? jint(JMath.round((this.height).toDouble() * this.value_jfield)) : layer.gdObject.height));
        final int count = jint(this.drawWidth * this.drawHeight);
        if (this.output.length < count) {
            this.output = jTagJavaArray('INT', List<int>.filled(count, 0));
        }
        final bool grey = ("BlackAndWhite" == this.target_jfield);
        final double brightness = (this.mode.endsWith("ButtonObjectEffectTween") ? this.value_jfield : 1.0);
        final double red = ((this.color_jfield >> 16 & 255)).toDouble() * brightness / 255.0;
        final double green = ((this.color_jfield >> 8 & 255)).toDouble() * brightness / 255.0;
        final double blue = ((this.color_jfield & 255)).toDouble() * brightness / 255.0;
        for (int y = 0; y < this.drawHeight; y++) {
            final int row = jint((jint(y * this.height) ~/ this.drawHeight) * this.width);
            for (int x = 0; x < this.drawWidth; x++) {
                final int px = this.source[row + jint(x * this.width) ~/ this.drawWidth];
                final int r = JMath.minInt(255, JMath.toInt32((((px >> 16 & 255)).toDouble() * red)));
                final int g = JMath.minInt(255, JMath.toInt32((((px >> 8 & 255)).toDouble() * green)));
                final int b = JMath.minInt(255, JMath.toInt32((((px & 255)).toDouble() * blue)));
                final int rgb = (grey ? jint((jint((r * 299 + g * 587 + b * 114)) ~/ 1000) * 0x010101) : jint(r << 16 | g << 8 | b));
                this.output[y * this.drawWidth + x] = (px & -16777216) | rgb;
            }
        }
        this.outlined = ("Outline" == this.target_jfield);
        if (this.outlined) {
            if (this.outline.length != count) {
                this.outline = jTagJavaArray('INT', List<int>.filled(count, 0));
            }
            for (int i = 0; i < count; i++) {
                this.outline[i] = (this.output[i] & -16777216) | this.edge;
            }
        }
    }
    

    bool paint(dynamic graphics, int x, int y) {
        if (this.output.length == 0) {
            return false;
        }
        if (this.outlined) {
            for (int step = 0; step < 16; step++) {
                final int dx = jint(JMath.round((this.thickness).toDouble() * JMath.cos((step).toDouble() * JMath.PI / 8.0)));
                final int dy = jint(JMath.round((this.thickness).toDouble() * JMath.sin((step).toDouble() * JMath.PI / 8.0)));
                graphics.drawRGB(this.outline, 0, this.drawWidth, jint(x + dx), jint(y + dy), this.drawWidth, this.drawHeight, true);
            }
        }
        graphics.drawRGB(this.output, 0, this.drawWidth, x, y, this.drawWidth, this.drawHeight, true);
        return true;
    }
}

