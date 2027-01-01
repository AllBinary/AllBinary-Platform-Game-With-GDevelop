// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/WeakHashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';

// Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
class GDEventForces {
    late WeakHashMap motions;

    // Java field initializers run after the base constructor
    void initFieldsGDEventForces() {
    this.motions = WeakHashMap();
    }

    GDEventForces() {
        this.initFieldsGDEventForces();
    }
    

    void setVelocity(dynamic layer, double x, double y) {
        final Motion motion = Motion();
        motion.vx = x;
        motion.vy = y;
        this.motions.put(layer.gdObject, motion);
    }
    

    void add(dynamic layer, double degrees, double speed) {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, Motion());
        }
        final Motion motion = this.motions.get(layer.gdObject);
        motion.vx += JMath.cos(JMath.toRadians(degrees)) * speed;
        motion.vy += JMath.sin(JMath.toRadians(degrees)) * speed;
    }
    

    double speed(dynamic layer) {
        if (!this.motions.containsKey(layer.gdObject)) {
            return 0.0;
        }
        final Motion motion = this.motions.get(layer.gdObject);
        return JMath.hypot(motion.vx, motion.vy);
    }
    

    double angle(dynamic layer) {
        if (!this.motions.containsKey(layer.gdObject)) {
            return (layer.gdObject.ForceAngle()).toDouble();
        }
        final Motion motion = this.motions.get(layer.gdObject);
        return ((360.0 + JMath.toDegrees(JMath.atan2(motion.vy, motion.vx)))).remainder(360.0);
    }
    

    void reflectNormal(dynamic layer, double nx, double ny) {
        if (!this.motions.containsKey(layer.gdObject)) {
            return;
        }
        final Motion motion = this.motions.get(layer.gdObject);
        final double dot = motion.vx * nx + motion.vy * ny;
        if (dot >= 0.0) {
            return;
        }
        motion.vx -= 2.0 * dot * nx;
        motion.vy -= 2.0 * dot * ny;
        motion.xFraction = 0.0;
        motion.yFraction = 0.0;
    }
    

    void reflect(dynamic layer, bool horizontal, int sign) {
        if (!this.motions.containsKey(layer.gdObject)) {
            return;
        }
        final Motion motion = this.motions.get(layer.gdObject);
        if (horizontal) {
            motion.vx = (sign).toDouble() * (motion.vx).abs();
            motion.xFraction = 0.0;
        } else {
            motion.vy = (sign).toDouble() * (motion.vy).abs();
            motion.yFraction = 0.0;
        }
    }
    

    void stop(dynamic layer) {
        this.motions.remove(layer.gdObject);
        layer.StopForce();
    }
    

    void impulse(dynamic layer, double degrees, double speed, int elapsed) {
        if (elapsed <= 0 || layer.isDestroyed()) {
            return;
        }
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, Motion());
        }
        final Motion motion = this.motions.get(layer.gdObject);
        final double distance = speed * (elapsed).toDouble() / 1000.0;
        this.advance(layer, motion, JMath.cos(JMath.toRadians(degrees)) * distance, JMath.sin(JMath.toRadians(degrees)) * distance, elapsed);
    }
    

    double component(GDGameLayer layer, bool horizontal, int frame) {
        final dynamic motion = this.motions.get(layer.gdObject);
        if (motion == null) {
            return 0.0;
        }
        final double base = (horizontal ? motion.vx : motion.vy);
        if (motion.impulseFrame != frame) {
            return base;
        }
        return base + ((horizontal ? motion.frameX : motion.frameY));
    }
    

    void impulseXY([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone, dynamic p4 = jnone]) {
        if (!identical(p3, jnone) && identical(p4, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && p1 is double && p2 is double && p3 is int) {
            this.impulseXY$4(p0, p1, p2, p3);
            return;
        }
        if (!identical(p4, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && p1 is double && p2 is double && p3 is int && p4 is int) {
            this.impulseXY$5(p0, p1, p2, p3, p4);
            return;
        }
        throw JException('NoSuchMethodError', 'impulseXY');
    }

    void impulseXY$4(dynamic layer, double vx, double vy, int elapsed) {
        this.moveBy(layer, vx * (elapsed).toDouble() / 1000.0, vy * (elapsed).toDouble() / 1000.0, elapsed);
    }
    

    void impulseXY$5(dynamic layer, double vx, double vy, int elapsed, int frame) {
        this.impulseXY(layer, vx, vy, elapsed);
        final Motion motion = this.motions.get(layer.gdObject);
        if (motion.impulseFrame != frame) {
            motion.frameX = 0.0;
            motion.frameY = 0.0;
            motion.impulseFrame = frame;
        }
        motion.frameX += vx;
        motion.frameY += vy;
    }
    

    void moveBy(dynamic layer, double dx, double dy, int elapsed) {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, Motion());
        }
        this.advance(layer, this.motions.get(layer.gdObject), dx, dy, elapsed);
    }
    

    void rotate(dynamic layer, double degrees) {
        if (!this.motions.containsKey(layer.gdObject)) {
            this.motions.put(layer.gdObject, Motion());
        }
        final Motion motion = this.motions.get(layer.gdObject);
        motion.angleFraction += degrees;
        final int turn = jint(JMath.round(motion.angleFraction));
        motion.angleFraction -= (turn).toDouble();
        if (turn != 0) {
            layer.gdObject.setAngle(jshort((layer.gdObject.Angle_Method() + turn)), layer);
        }
    }
    

    void advance(dynamic layer, dynamic motion, double x, double y, int elapsed) {
        motion.xFraction += x;
        motion.yFraction += y;
        final int dx = jint(JMath.round(motion.xFraction));
        final int dy = jint(JMath.round(motion.yFraction));
        motion.xFraction -= (dx).toDouble();
        motion.yFraction -= (dy).toDouble();
        layer.setPosition(jint(layer.getXP() + dx), jint(layer.getYP() + dy), layer.getZP());
        layer.updateGDObject(elapsed);
    }
    

    void step(BasicArrayList layers, int elapsed) {
        if (elapsed <= 0) {
            return;
        }
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(i));
            if (!this.motions.containsKey(layer.gdObject) || layer.isDestroyed()) {
                continue;
            }
            final Motion motion = this.motions.get(layer.gdObject);
            this.advance(layer, motion, motion.vx * (elapsed).toDouble() / 1000.0, motion.vy * (elapsed).toDouble() / 1000.0, elapsed);
        }
    }
    

    void reset() {
        this.motions.clear();
    }
}

class Motion {
    double vx = 0.0;
    double vy = 0.0;
    double xFraction = 0.0;
    double yFraction = 0.0;
    double angleFraction = 0.0;
    int impulseFrame = 0;
    double frameX = 0.0;
    double frameY = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsMotion() {
        this.vx = 0.0;
        this.vy = 0.0;
        this.xFraction = 0.0;
        this.yFraction = 0.0;
        this.angleFraction = 0.0;
        this.impulseFrame = -1;
        this.frameX = 0.0;
        this.frameY = 0.0;
    }

    Motion() {
        this.initFieldsMotion();
    }
}

