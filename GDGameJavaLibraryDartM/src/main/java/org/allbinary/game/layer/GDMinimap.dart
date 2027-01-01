// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRichText.dart';

// Projects live layer positions into a fixed map or a player-relative radar. 
class GDMinimap {
    static final GDMinimap NONE = GDMinimap();
    late ArrayList dots;
    dynamic pixels;
    int used = 0;
    int count = 0;
    int width = 0;
    int height = 0;
    int shiftX = 0;
    int shiftY = 0;
    bool follow = false;
    bool round = false;
    bool rotate = false;
    double sweep = 0.0;
    double speed = 0.0;
    double focusX = 0.0;
    double focusY = 0.0;
    double angle = 0.0;
    double radiusX = 0.0;
    double radiusY = 0.0;
    double scaleX = 0.0;
    double scaleY = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDMinimap() {
    this.dots = ArrayList();
    this.pixels = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.used = 0;
    this.count = 0;
    this.width = 0;
    this.height = 0;
    this.shiftX = 0;
    this.shiftY = 0;
    this.follow = false;
    this.round = false;
    this.rotate = false;
    this.sweep = 0.0;
    this.speed = 0.0;
    this.focusX = 0.0;
    this.focusY = 0.0;
    this.angle = 0.0;
    this.radiusX = 0.0;
    this.radiusY = 0.0;
    this.scaleX = 0.0;
    this.scaleY = 0.0;
    }

    GDMinimap() {
        this.initFieldsGDMinimap();
    }
    

    void begin(GDGameLayer map, bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int shiftX, int shiftY, int elapsed) {
        this.used = 0;
        this.width = map.gdObject.width;
        this.height = map.gdObject.height;
        this.shiftX = shiftX;
        this.shiftY = shiftY;
        this.follow = follow;
        this.round = round;
        this.rotate = rotate;
        this.speed = speed;
        this.sweep = ((this.sweep + (elapsed).toDouble() * speed * 0.001)).remainder(360.0);
        this.focusX = left + areaWidth / 2.0;
        this.focusY = top + areaHeight / 2.0;
        this.angle = 0.0;
        this.radiusX = JMath.maxDouble(1.0, (this.width).toDouble() / 2.0 - padding);
        this.radiusY = JMath.maxDouble(1.0, (this.height).toDouble() / 2.0 - padding);
        this.scaleX = this.radiusX / JMath.maxDouble(1.0, (follow ? range : areaWidth / 2.0));
        this.scaleY = this.radiusY / JMath.maxDouble(1.0, (follow ? range : areaHeight / 2.0));
    }
    

    void focus(dynamic candidates) {
        if (!this.follow || candidates.size() == 0) {
            return;
        }
        final GDGameLayer target = jJavaCast<GDGameLayer>(candidates.get(0));
        this.focusX = (jint(target.gdObject.CenterX() + this.shiftX - (target.viewOriginX as int))).toDouble();
        this.focusY = (jint(target.gdObject.CenterY() + this.shiftY - (target.viewOriginY as int))).toDouble();
        if (this.rotate) {
            this.angle = (-target.gdObject.Angle_Method()).toDouble();
        }
    }
    

    void mark(BasicArrayList layers, String color, String shape, double size, bool edge, bool rotateMarker) {
        final int rgb = GDRichText.rgb(color);
        final double cos = JMath.cos(JMath.toRadians(this.angle));
        final double sin = JMath.sin(JMath.toRadians(this.angle));
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            final double dx = (jint(layer.gdObject.CenterX() + this.shiftX - (layer.viewOriginX as int))).toDouble() - this.focusX;
            final double dy = (jint(layer.gdObject.CenterY() + this.shiftY - (layer.viewOriginY as int))).toDouble() - this.focusY;
            double x = (dx * cos - dy * sin) * this.scaleX;
            double y = (dy * cos + dx * sin) * this.scaleY;
            final double distance = (this.round ? JMath.hypot(x / this.radiusX, y / this.radiusY) : JMath.maxDouble((x / this.radiusX).abs(), (y / this.radiusY).abs()));
            if (distance > 1.0) {
                if (!edge) {
                    continue;
                }
                x /= distance;
                y /= distance;
            }
            if (this.used == this.dots.size()) {
                this.dots.add(jTagJavaArray('INT', List<int>.filled(6, 0)));
            }
            final List<int> dot = this.dots.get(jold(this.used, this.used = jint(this.used + 1)));
            dot[0] = jint(JMath.round(x));
            dot[1] = jint(JMath.round(y));
            dot[2] = rgb;
            dot[3] = JMath.maxInt(1, jint(JMath.round(size / 2.0)));
            dot[4] = (("Square" == shape) ? 4 : (("Triangle" == shape) ? 3 : (("Star" == shape) ? 10 : (("Diamond" == shape) ? 8 : 0))));
            dot[5] = jint(JMath.toInt32(this.angle) + (((rotateMarker ? layer.gdObject.Angle_Method() : 0)) as int));
        }
    }
    

    void finish() {
        this.count = this.used;
    }
    

    void line(int x1, int y1, int x2, int y2, int rgb) {
        final int length = JMath.maxInt(1, JMath.maxInt(jint((jint(x2 - x1)).abs()), jint((jint(y2 - y1)).abs())));
        for (int i = 0; i <= length; i = jint(i + 1)) {
            final int x = jint(x1 + jsaturate(JMath.round(jfloat(jfloat(jfloat((jint((x2 - x1))).toDouble()) * jfloat((i).toDouble())) / jfloat((length).toDouble())))));
            final int y = jint(y1 + jsaturate(JMath.round(jfloat(jfloat(jfloat((jint((y2 - y1))).toDouble()) * jfloat((i).toDouble())) / jfloat((length).toDouble())))));
            if (x >= 0 && x < this.width && y >= 0 && y < this.height) {
                this.pixels[y * this.width + x] = -16777216 | rgb;
            }
        }
    }
    

    void paint(dynamic graphics, int left, int top) {
        if (this.width <= 0 || this.height <= 0) {
            return;
        }
        if (this.pixels.length != jint(this.width * this.height)) {
            this.pixels = jTagJavaArray('INT', List<int>.filled(jint(this.width * this.height), 0));
        } else {
            Arrays.fill(this.pixels, 0);
        }
        final int cx = this.width ~/ 2;
        final int cy = this.height ~/ 2;
        if (this.speed != 0.0) {
            this.line(cx, cy, jint(cx + JMath.toInt32((this.radiusX * JMath.cos(JMath.toRadians(this.sweep))))), jint(cy + JMath.toInt32((this.radiusY * JMath.sin(JMath.toRadians(this.sweep))))), 0x55bb99);
        }
        for (int i = 0; i < this.count; i++) {
            final List<int> dot = this.dots.get(i);
            final int x = jint(cx + (dot[0] as int));
            final int y = jint(cy + (dot[1] as int));
            final int r = dot[3];
            if (dot[4] == 0 || dot[4] == 4) {
                for (int row = jint(-r); row <= r; row = jint(row + 1)) {
                    final int extent = (dot[4] == 4 ? r : JMath.toInt32(JMath.sqrt((jint(r * r - row * row)).toDouble())));
                    this.line(jint(x - extent), jint(y + row), jint(x + extent), jint(y + row), dot[2]);
                }
            } else {
                final int sides = (dot[4] == 8 ? 4 : dot[4]);
                int previousX = x;
                int previousY = y;
                for (int point = 0; point <= sides; point = jint(point + 1)) {
                    final double angle = JMath.toRadians((dot[5]).toDouble() + (point).toDouble() * 360.0 / (sides).toDouble());
                    final int radius = (sides == 10 && point % 2 == 1 ? r ~/ 2 : r);
                    final int nextX = jint(x + jint(JMath.round((radius).toDouble() * JMath.cos(angle))));
                    final int nextY = jint(y + jint(JMath.round((radius).toDouble() * JMath.sin(angle))));
                    if (point > 0) {
                        this.line(previousX, previousY, nextX, nextY, dot[2]);
                    }
                    previousX = nextX;
                    previousY = nextY;
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, left, top, this.width, this.height, true);
    }
}

