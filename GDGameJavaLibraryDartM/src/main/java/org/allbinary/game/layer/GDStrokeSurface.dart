// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';

// Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
class GDStrokeSurface {
    static final GDStrokeSurface EMPTY = GDStrokeSurface(0, 0);
    int stride = 0;
    int rows = 0;
    dynamic pixels;
    int left_jfield = 0;
    int top_jfield = 0;
    int right = 0;
    int bottom = 0;
    int color = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDStrokeSurface() {
    
    
    
    
    
    this.right = 0;
    this.bottom = 0;
    this.color = -16777216;
    }
    

    GDStrokeSurface(int width, int height) {
        this.initFieldsGDStrokeSurface();
        this.stride = width;
        this.rows = height;
        this.pixels = jTagJavaArray('INT', List<int>.filled(jint(width * height), 0));
        this.left_jfield = width;
        this.top_jfield = height;
    }
    

    int width() {
        return JMath.maxInt(0, jint(this.right - this.left_jfield));
    }
    

    int height() {
        return JMath.maxInt(0, jint(this.bottom - this.top_jfield));
    }
    

    int left() {
        return this.left_jfield;
    }
    

    int top() {
        return this.top_jfield;
    }
    

    void setColor(int rgb) {
        if (!identical(this, GDStrokeSurface.EMPTY)) {
            this.color = -16777216 | rgb;
        }
    }
    

    void clear() {
        if (this.width() == 0) {
            return;
        }
        for (int y = this.top_jfield; y < this.bottom; y++) {
            Arrays.fill(this.pixels, jint(y * this.stride + this.left_jfield), jint(y * this.stride + this.right), 0);
        }
        this.left_jfield = this.stride;
        this.right = 0;
        this.top_jfield = this.rows;
        this.bottom = 0;
    }
    

    void stroke(double x1, double y1, double x2, double y2, double diameter) {
        if (diameter <= 0.0 || identical(this, GDStrokeSurface.EMPTY)) {
            return;
        }
        final double radius = JMath.maxDouble(0.5, diameter / 2.0);
        final int minX = JMath.maxInt(0, JMath.toInt32(JMath.floor(JMath.minDouble(x1, x2) - radius)));
        final int minY = JMath.maxInt(0, JMath.toInt32(JMath.floor(JMath.minDouble(y1, y2) - radius)));
        final int maxX = JMath.minInt(jint(this.stride - 1), JMath.toInt32(JMath.ceil(JMath.maxDouble(x1, x2) + radius)));
        final int maxY = JMath.minInt(jint(this.rows - 1), JMath.toInt32(JMath.ceil(JMath.maxDouble(y1, y2) + radius)));
        final double dx = x2 - x1;
        final double dy = y2 - y1;
        final double squared = dx * dx + dy * dy;
        for (int y = minY; y <= maxY; y = jint(y + 1)) {
            for (int x = minX; x <= maxX; x = jint(x + 1)) {
                final double t = (squared == 0.0 ? 0.0 : JMath.maxDouble(0.0, JMath.minDouble(1.0, (((x).toDouble() - x1) * dx + ((y).toDouble() - y1) * dy) / squared)));
                final double rx = (x).toDouble() - x1 - t * dx;
                final double ry = (y).toDouble() - y1 - t * dy;
                if (rx * rx + ry * ry <= radius * radius) {
                    this.pixels[y * this.stride + x] = this.color;
                    this.left_jfield = (this.left_jfield < x ? this.left_jfield : x);
                    this.top_jfield = (this.top_jfield < y ? this.top_jfield : y);
                    this.right = JMath.maxInt(this.right, jint(x + 1));
                    this.bottom = JMath.maxInt(this.bottom, jint(y + 1));
                }
            }
        }
    }
    

    int pixel(int x, int y) {
        if (x < this.left_jfield || x >= this.right || y < this.top_jfield || y >= this.bottom) {
            return 0;
        }
        return this.pixels[y * this.stride + x];
    }
    

    GDStrokeSurface snapshot() {
        if (this.width() == 0) {
            return GDStrokeSurface.EMPTY;
        }
        final GDStrokeSurface image = GDStrokeSurface(this.width(), this.height());
        image.left_jfield = 0;
        image.top_jfield = 0;
        image.right = image.stride;
        image.bottom = image.rows;
        for (int row = 0; row < image.rows; row++) {
            JSystem.arraycopy(this.pixels, jint((row + this.top_jfield) * this.stride + this.left_jfield), image.pixels, jint(row * (image.stride as int)), image.stride);
        }
        return image;
    }
    

    void paint(dynamic graphics, int x, int y) {
        if (this.width() > 0 && this.height() > 0) {
            graphics.drawRGB(this.pixels, jint(this.top_jfield * this.stride + this.left_jfield), this.stride, jint(x + this.left_jfield), jint(y + this.top_jfield), this.width(), this.height(), true);
        }
    }
}

