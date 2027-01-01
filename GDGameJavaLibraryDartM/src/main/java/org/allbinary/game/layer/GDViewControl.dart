// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRichText.dart';

// Screen controls and outline for a primitive drawing object. 
class GDViewControl {
    static final GDViewControl EMPTY = GDViewControl();
    int width = 0;
    int size = 0;
    int color = 0;
    int trackHeight = 0;
    double low = 0.0;
    double high = 0.0;
    double spacing = 0.0;
    double value_jfield = 0.0;
    bool checkbox_jfield = false;
    bool checked_jfield = false;
    bool readOnly = false;
    bool topAligned = false;
    bool border = false;
    int left = 0;
    int top = 0;
    int right = 0;
    int bottom = 0;
    int outline = 0;
    int thickness = 0;
    bool drawBorder = false;
    dynamic pixels;
    int lineColor = 0;
    int filledWidth = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDViewControl() {
    this.width = 0;
    this.size = 0;
    this.color = 0;
    this.trackHeight = 0;
    this.low = 0.0;
    this.high = 0.0;
    this.spacing = 0.0;
    this.value_jfield = 0.0;
    this.checkbox_jfield = false;
    this.checked_jfield = false;
    this.readOnly = false;
    this.topAligned = false;
    this.border = false;
    this.left = 0;
    this.top = 0;
    this.right = 0;
    this.bottom = 0;
    this.outline = 0;
    this.thickness = 1;
    this.drawBorder = false;
    this.pixels = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.lineColor = 0;
    this.filledWidth = -1;
    }

    GDViewControl() {
        this.initFieldsGDViewControl();
    }
    

    void meter(int width, int height, double maximum, double value) {
        if (width < 1 || height < 1 || width > 4096 || height > 4096 || jint(width * height) > 4194304) {
            throw JException('IllegalArgumentException', "Invalid continuous bar dimensions");
        }
        this.slider(width, height, 1, 0x1877d3, 0.0, maximum, 0.0, value);
        this.readOnly = true;
        this.topAligned = true;
    }
    

    double maximum() {
        return this.high;
    }
    

    bool isMeter() {
        return this.topAligned;
    }
    

    int parseColor(String tint) {
        return GDRichText.rgb(JString.replace(tint, " ", ""));
    }
    

    void slider(int length, int height, int thumb, int tint, double minimum, double maximum, double interval, double initial) {
        this.width = (1 > length ? 1 : length);
        this.trackHeight = (1 > height ? 1 : height);
        this.size = (1 > thumb ? 1 : thumb);
        this.color = tint;
        this.low = minimum;
        this.high = maximum;
        this.spacing = interval;
        this.setValue(initial);
    }
    

    void checkbox(int side, int tint, bool initial) {
        this.checkbox_jfield = true;
        this.color = tint;
        this.size = side;
        this.checked_jfield = initial;
    }
    

    void setChecked(bool value) {
        this.checked_jfield = value;
    }
    

    void setReadOnly(bool readOnly) {
        this.readOnly = readOnly;
    }
    

    bool checked() {
        return this.checked_jfield;
    }
    

    void setValue(double next) {
        this.value_jfield = JMath.minDouble(this.high, JMath.maxDouble(this.low, next));
    }
    

    void setMaximum(double maximum) {
        this.high = JMath.maxDouble(this.low, maximum);
        this.setValue(this.value_jfield);
    }
    

    double value() {
        return this.value_jfield;
    }
    

    bool contains(int x, int y) {
        if (this.readOnly) {
            return false;
        }
        if (this.checkbox_jfield) {
            return x >= 0 && y >= 0 && x < this.size && y < this.size;
        }
        return !this.border && x >= jint(-this.size) ~/ 2 && x <= jint(this.width + this.size ~/ 2) && jint((y).abs()) <= this.size;
    }
    

    void input(int x, bool press) {
        if (this.readOnly) {
            return;
        }
        if (this.checkbox_jfield) {
            if (press) {
                this.checked_jfield = !this.checked_jfield;
            }
            return;
        }
        final double offset = (x).toDouble() * (this.high - this.low) / (this.width).toDouble();
        if (this.spacing > 0.0) {
            final int ticks = JMath.round(offset / this.spacing);
            final double inverse = 1.0 / this.spacing;
            this.setValue(this.low + ((inverse == JMath.rint(inverse) ? (ticks).toDouble() / inverse : (ticks).toDouble() * this.spacing)));
        } else {
            this.setValue(this.low + offset);
        }
    }
    

    void rectangle(int x1, int y1, int x2, int y2, int tint) {
        this.border = true;
        this.drawBorder = true;
        this.left = x1;
        this.top = y1;
        this.right = x2;
        this.bottom = y2;
        this.color = tint;
    }
    

    void beginFrame() {
        this.drawBorder = false;
    }
    

    void paintMeter(dynamic graphics, int x, int y) {
        final int filled = (this.high > this.low ? jint(JMath.round((this.width).toDouble() * (this.value_jfield - this.low) / (this.high - this.low))) : 0);
        final int length = jint(this.width * this.trackHeight);
        if (length != this.pixels.length || filled != this.filledWidth || this.lineColor != this.color) {
            if (this.pixels.length != length) {
                this.pixels = jTagJavaArray('INT', List<int>.filled(length, 0));
            }
            this.lineColor = this.color;
            this.filledWidth = filled;
            final int paint = -16777216 | this.color;
            for (int column = 0; column < this.width; column++) {
                this.pixels[column] = (column < filled ? paint : 0x609ba9b8);
            }
            for (int offset = this.width; offset < length; offset = jint(offset + this.width)) {
                JSystem.arraycopy(this.pixels, 0, this.pixels, offset, this.width);
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, x, (this.topAligned ? y : jint(y - this.trackHeight ~/ 2)), this.width, this.trackHeight, true);
    }
    

    void edge(dynamic graphics, int x, int y, int width, int height) {
        final int left = JMath.maxInt(x, graphics.getClipX());
        final int top = JMath.maxInt(y, graphics.getClipY());
        final int right = JMath.minInt(jint(x + width), jint(graphics.getClipX() + (graphics.getClipWidth() as int)));
        final int bottom = JMath.minInt(jint(y + height), jint(graphics.getClipY() + (graphics.getClipHeight() as int)));
        if (left >= right || top >= bottom) {
            return;
        }
        final int length = jint((right - left) * (bottom - top));
        if (length > this.pixels.length || this.lineColor != this.color) {
            this.pixels = jTagJavaArray('INT', List<int>.filled(length, 0));
            this.lineColor = this.color;
            Arrays.fill(this.pixels, -16777216 | this.color);
        }
        graphics.drawRGB(this.pixels, 0, jint(right - left), left, top, jint(right - left), jint(bottom - top), true);
    }
    

    void paint(dynamic graphics, int x, int y) {
        if (this.border) {
            if (this.drawBorder) {
                final int width = jint(this.right - this.left);
                final int height = jint(this.bottom - this.top);
                this.edge(graphics, jint(x + this.left), jint(y + this.top), width, this.thickness);
                this.edge(graphics, jint(x + this.left), jint(y + this.bottom - this.thickness), width, this.thickness);
                this.edge(graphics, jint(x + this.left), jint(y + this.top), this.thickness, height);
                this.edge(graphics, jint(x + this.right - this.thickness), jint(y + this.top), this.thickness, height);
            }
            return;
        }
        if (this.readOnly && !this.checkbox_jfield && (this.topAligned || this.trackHeight >= this.size)) {
            this.paintMeter(graphics, x, y);
            return;
        }
        final int radius = this.size ~/ 2;
        final int width = (this.checkbox_jfield ? this.size : jint(this.width + this.size));
        if (width <= 0 || this.size <= 0) {
            return;
        }
        if (this.pixels.length != jint(width * this.size)) {
            this.pixels = jTagJavaArray('INT', List<int>.filled(jint(width * this.size), 0));
        }
        final int thumb = jint(radius + ((this.high > this.low ? jint(JMath.round((this.width).toDouble() * (this.value_jfield - this.low) / (this.high - this.low))) : 0)));
        final int ink = -16777216 | this.color;
        for (int row = 0; row < this.size; row++) {
            for (int column = 0; column < width; column++) {
                int pixel = 0;
                if (this.checkbox_jfield) {
                    final bool edge = row < 2 || column < 2 || row >= jint(this.size - 2) || column >= jint(this.size - 2);
                    final bool tick = jint((jint(row + ((jint(column - this.size ~/ 3)).abs() as int) - jint(this.size * 2) ~/ 3)).abs()) <= 1 && column >= this.size ~/ 6 && column < jint(this.size * 5) ~/ 6;
                    pixel = (edge || (this.checked_jfield && !tick) ? ink : -1);
                } else {
                    final int dx = jint(column - thumb);
                    final int dy = jint(row - radius);
                    if (jint(dx * dx + dy * dy) <= jint(radius * radius)) {
                        pixel = ink;
                    } else if (column >= radius && column < jint(width - radius) && row >= radius - this.trackHeight ~/ 2 && row < jint(radius - this.trackHeight ~/ 2 + this.trackHeight)) {
                        pixel = (column < thumb ? ink : -6575688);
                    }
                }
                this.pixels[row * width + column] = pixel;
            }
        }
        graphics.drawRGB(this.pixels, 0, width, (this.checkbox_jfield ? x : jint(x - radius)), (this.checkbox_jfield ? y : jint(y - radius)), width, this.size, true);
    }
}

