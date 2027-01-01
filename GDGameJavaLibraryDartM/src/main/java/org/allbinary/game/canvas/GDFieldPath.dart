// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/GDMarchingField.dart';
import 'package:allbinary/org/allbinary/game/layer/GDPrimitiveDrawing.dart';

// A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
class GDFieldPath {
    double width = 0.0;
    double height = 0.0;
    double minimumLength = 0.0;
    late List<double> x;
    late List<double> y;
    int count = 0;
    int frame = 0;
    double length = 0.0;
    bool start = false;
    bool vertex = false;
    bool done = false;
    bool drawing = false;
    double hitX = 0.0;
    double hitY = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDFieldPath() {
    
    
    
    this.x = jTagJavaArray('DOUBLE', List<double>.filled(32, 0.0));
    this.y = jTagJavaArray('DOUBLE', List<double>.filled(32, 0.0));
    this.count = 0;
    this.frame = -1;
    this.length = 0.0;
    this.start = false;
    this.vertex = false;
    this.done = false;
    this.drawing = false;
    this.hitX = 0.0;
    this.hitY = 0.0;
    }
    

    GDFieldPath(double width, double height, double minimumLength) {
        this.initFieldsGDFieldPath();
        this.width = JMath.maxDouble(1.0, width);
        this.height = JMath.maxDouble(1.0, height);
        this.minimumLength = minimumLength;
    }
    

    void append(double x, double y) {
        if (this.count == this.x.length) {
            this.x = Arrays.copyOf(this.x, jint(this.count * 2));
            this.y = Arrays.copyOf(this.y, jint(this.count * 2));
        }
        if (this.count > 0) {
            this.length += JMath.hypot(this.x[this.count - 1] - x, this.y[this.count - 1] - y);
        }
        this.x[this.count] = x;
        this.y[this.count] = y;
        this.count = jint(this.count + 1);
    }
    

    void reset(bool down, double x, double y) {
        this.start = false;
        this.vertex = false;
        this.done = false;
        this.drawing = down;
        this.count = 0;
        this.length = 0.0;
        if (down) {
            this.append(x, y);
        }
    }
    

    bool step(int frame, bool down, double x, double y) {
        if (this.frame == frame) {
            return false;
        }
        this.frame = frame;
        this.start = false;
        this.vertex = false;
        this.done = false;
        if (!this.drawing && down) {
            this.reset(true, x, y);
            this.start = true;
        } else if (this.drawing) {
            final int last = jint(this.count - 1);
            if (JMath.floor(x / this.width) != JMath.floor(this.x[last] / this.width) || JMath.floor(y / this.height) != JMath.floor(this.y[last] / this.height)) {
                this.append(x, y);
                this.vertex = true;
            }
            if (!down) {
                this.drawing = false;
                this.done = this.length >= this.minimumLength;
                this.vertex = false;
            }
        }
        return true;
    }
    

    bool condition(String type) {
        if (type.endsWith("::PathIsStarted")) {
            return this.start;
        }
        if (type.endsWith("::VertexIsAdded")) {
            return this.vertex;
        }
        if (type.endsWith("::PathIsDone")) {
            return this.done;
        }
        if (type.endsWith("::IsDrawingPath")) {
            return this.drawing;
        }
        if (type.endsWith("::PathIsLongEnough")) {
            return this.length >= this.minimumLength;
        }
        if (type.endsWith("::HasIntersection")) {
            return this.crossed();
        }
        return false;
    }
    

    bool crossed() {
        final int last = jint(this.count - 1);
        if (last < 3) {
            return false;
        }
        final double ax = this.x[last - 1];
        final double ay = this.y[last - 1];
        final double dx = this.x[last] - ax;
        final double dy = this.y[last] - ay;
        for (int i = 1; i < jint(last - 1); i++) {
            final double ex = this.x[i] - this.x[i - 1];
            final double ey = this.y[i] - this.y[i - 1];
            final double divisor = dx * ey - dy * ex;
            if (divisor == 0.0) {
                continue;
            }
            final double ux = this.x[i - 1] - ax;
            final double uy = this.y[i - 1] - ay;
            final double t = (ux * ey - uy * ex) / divisor;
            final double u = (ux * dy - uy * dx) / divisor;
            if (t >= 0.0 && t <= 1.0 && u >= 0.0 && u <= 1.0) {
                this.hitX = ax + t * dx;
                this.hitY = ay + t * dy;
                return true;
            }
        }
        return false;
    }
    

    bool intersects(GDMarchingField field, double x, double y) {
        for (int i = 0; i <= this.count; i = jint(i + 1)) {
            final double px = (i == this.count ? x : this.x[i]);
            final double py = (i == this.count ? y : this.y[i]);
            if (field.contains(px, py)) {
                this.hitX = px;
                this.hitY = py;
                return true;
            }
        }
        return false;
    }
    

    void deposit(GDMarchingField field) {
        for (int i = 1; i < this.count; i++) {
            field.stroke(this.x[i - 1], this.y[i - 1], this.x[i], this.y[i], 10.0, 1.5, false);
        }
    }
    

    void display(dynamic layer, double x, double y) {
        if (!((layer.primitiveDrawing is GDPrimitiveDrawing))) {
            return;
        }
        final GDPrimitiveDrawing painter = (layer.primitiveDrawing as GDPrimitiveDrawing);
        painter.clearShapes();
        if (!this.drawing) {
            return;
        }
        for (int i = 1; i <= this.count; i = jint(i + 1)) {
            final double px = (i == this.count ? x : this.x[i]);
            final double py = (i == this.count ? y : this.y[i]);
            painter.draw(false, jint(JMath.toInt32(this.x[i - 1]) - (layer.getXP() as int)), jint(JMath.toInt32(this.y[i - 1]) - (layer.getYP() as int)), jint(JMath.toInt32(px) - (layer.getXP() as int)), jint(JMath.toInt32(py) - (layer.getYP() as int)), 4);
        }
    }
}

