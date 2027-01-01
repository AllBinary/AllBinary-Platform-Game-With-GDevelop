// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

// Clockwise phase follows the four edge durations, with a movable origin. 
class GDRectanglePath {
    static final GDRectanglePath EMPTY = GDRectanglePath();
    double left = 0.0;
    double right = 0.0;
    double top = 0.0;
    double bottom = 0.0;
    double horizontal = 0.0;
    double vertical = 0.0;
    double progress = 0.0;
    late String easing;
    int previousX = 0;
    int previousY = 0;
    bool clockwise = false;

    // Java field initializers run after the base constructor
    void initFieldsGDRectanglePath() {
    
    
    
    
    
    
    this.progress = 0.0;
    this.easing = "";
    
    
    
    }
    

    GDRectanglePath() {
        this.initFieldsGDRectanglePath();
    }
    

    GDRectanglePath.with8(GDGameLayer layer, double width, double height, double horizontal, double vertical, bool clockwise, String corner, String easing) {
        this.initFieldsGDRectanglePath();
        this.previousX = layer.getXP();
        this.previousY = layer.getYP();
        this.left = (this.previousX).toDouble() - ((corner.contains("right") ? width : 0.0));
        this.top = (this.previousY).toDouble() - ((corner.startsWith("Bottom") ? height : 0.0));
        this.right = this.left + width;
        this.bottom = this.top + height;
        this.horizontal = JMath.maxDouble(0.001, horizontal);
        this.vertical = JMath.maxDouble(0.001, vertical);
        this.clockwise = clockwise;
        this.easing = easing;
        this.corner(corner);
    }
    

    double duration() {
        return 2.0 * (this.horizontal + this.vertical);
    }
    

    void nearestCorner(double x, double y) {
        final bool rightSide = (this.right - x).abs() < (this.left - x).abs();
        final bool bottomSide = (this.bottom - y).abs() < (this.top - y).abs();
        if (bottomSide) {
            this.corner((rightSide ? "Bottom-right corner" : "Bottom-left corner"));
        } else {
            this.corner((rightSide ? "Top-right corner" : "Top-left corner"));
        }
    }
    

    void corner(dynamic corner) {
        switch (corner) {
            case "Top-right corner":
                this.progress = this.horizontal / this.duration();
                break;
            case "Bottom-right corner":
                this.progress = 0.5;
                break;
            case "Bottom-left corner":
                this.progress = 0.5 + this.horizontal / this.duration();
                break;
            default:
                this.progress = 0.0;
        }
    }
    

    int edge() {
        final double t = this.progress * this.duration();
        if (t < this.horizontal) {
            return 0;
        }
        if (t < this.horizontal + this.vertical) {
            return 1;
        }
        if (t < 2.0 * this.horizontal + this.vertical) {
            return 2;
        }
        return 3;
    }
    

    bool matches(String condition) {
        final int edge = this.edge();
        final int moving = (jint((edge + ((this.clockwise ? 0 : 2))))).remainder(4);
        switch (condition) {
            case "IsMovingClockwise":
                return this.clockwise;
            case "IsMovingRight":
                return moving == 0;
            case "IsMovingDown":
                return moving == 1;
            case "IsMovingLeft":
                return moving == 2;
            case "IsMovingUp":
                return moving == 3;
            case "IsOnTop":
                return edge == 0;
            case "IsOnRight":
                return edge == 1;
            case "IsOnBottom":
                return edge == 2;
            case "IsOnLeft":
                return edge == 3;
            default:
                throw JException('IllegalArgumentException', condition);
        }
    }
    

    double value(String property) {
        switch (property) {
            case "HorizontalEdgeDuration":
                return this.horizontal;
            case "VerticalEdgeDuration":
                return this.vertical;
            case "Left":
                return this.left;
            case "Right":
                return this.right;
            case "Top":
                return this.top;
            case "Bottom":
                return this.bottom;
            case "Width":
                return this.right - this.left;
            case "Height":
                return this.bottom - this.top;
            case "LoopDuration":
                return this.duration();
            case "CurrentTime":
                return this.progress * this.duration();
            default:
                throw JException('IllegalArgumentException', property);
        }
    }
    

    void toggle() {
        this.clockwise = !this.clockwise;
    }
    

    void set(dynamic property, double value) {
        switch (property) {
            case "SetLeft":
                this.left = value;
                break;
            case "SetRight":
                this.right = value;
                break;
            case "SetTop":
                this.top = value;
                break;
            case "SetBottom":
                this.bottom = value;
                break;
            case "SetHorizontalEdgeDuration":
                this.horizontal = JMath.maxDouble(0.001, value);
                break;
            case "SetVerticalEdgeDuration":
                this.vertical = JMath.maxDouble(0.001, value);
                break;
            default:
                throw JException('IllegalArgumentException', property);
        }
    }
    

    double ease(double t) {
        if (("easeInOutSine" == this.easing)) {
            return (1.0 - JMath.cos(JMath.PI * t)) * 0.5;
        }
        if (("easeInOutBack" == this.easing)) {
            final double s = 1.70158 * 1.525;
            final double x = (t < 0.5 ? 2.0 * t : 2.0 * t - 2.0);
            return (t < 0.5 ? x * x * ((s + 1.0) * x - s) / 2.0 : (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0);
        }
        if (("easeInOutQuad" == this.easing)) {
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        }
        return t;
    }
    

    void step(GDGameLayer layer, int millis) {
        if (identical(this, GDRectanglePath.EMPTY)) {
            return;
        }
        final int dx = jint(layer.getXP() - this.previousX);
        final int dy = jint(layer.getYP() - this.previousY);
        this.left += (dx).toDouble();
        this.right += (dx).toDouble();
        this.top += (dy).toDouble();
        this.bottom += (dy).toDouble();
        final double time = this.duration() * this.progress;
        final int edge = this.edge();
        double x = this.left;
        double y = this.top;
        final double width = this.right - this.left;
        final double height = this.bottom - this.top;
        switch (edge) {
            case 0:
                x += width * this.ease(time / this.horizontal);
                break;
            case 1:
                x = this.right;
                y += height * this.ease((time - this.horizontal) / this.vertical);
                break;
            case 2:
                y = this.bottom;
                x = this.right - width * this.ease((time - this.horizontal - this.vertical) / this.horizontal);
                break;
            case 3:
                y = this.bottom - height * this.ease((time - 2.0 * this.horizontal - this.vertical) / this.vertical);
                break;
            default:
                throw JException('IllegalStateException', '');
        }
        this.previousX = jint(JMath.round(x));
        this.previousY = jint(JMath.round(y));
        layer.gdObject.setX(this.previousX);
        layer.gdObject.setY(this.previousY);
        layer.updatePosition();
        this.progress += (((this.clockwise ? 1 : -1)) * millis).toDouble() / (1000.0 * this.duration());
        this.progress -= JMath.floor(this.progress);
    }
}

