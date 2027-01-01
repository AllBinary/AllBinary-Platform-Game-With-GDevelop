// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/IdentityHashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';

// Fixed-step ground and air motion on a Tiled polygon profile. 
class GDHedgehogMotion {
    late IdentityHashMap bodies;

    // Java field initializers run after the base constructor
    void initFieldsGDHedgehogMotion() {
    this.bodies = IdentityHashMap();
    }

    GDHedgehogMotion() {
        this.initFieldsGDHedgehogMotion();
    }
    

    Body body(dynamic layer) {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, Body(layer));
        }
        return this.bodies.get(layer);
    }
    

    void reset() {
        this.bodies.clear();
    }
    

    void control(dynamic layer, dynamic control) {
        final Body body = this.body(layer);
        if (("Left" == control)) {
            body.left = true;
        } else if (("Right" == control)) {
            body.right = true;
        } else if (("Jump" == control)) {
            body.jump = true;
        }
    }
    

    static double approach(double value, double target, double change) {
        return (value < target ? JMath.minDouble(target, value + change) : JMath.maxDouble(target, value - change));
    }
    

    void step(GDGameLayer layer, GDInstructionState state, Profile profile, int milliseconds, String name, bool controls, double gravity, double jump, double maxSpeed, double fallLimit, double acceleration, double airAcceleration, double friction, double braking, double jumpReducer, double originToFoot, double sensor) {
        final Body body = this.body(layer);
        final GDObject anyType = layer.gdObject;
        final double foot = (anyType.height).toDouble();
        if (controls) {
            body.left |= state.held("Left");
            body.right |= state.held("Right");
            body.jump |= state.held("Space");
        }
        if (JMath.round(body.x) != layer.getXP() || JMath.round(body.y) != layer.getYP()) {
            body.x = (layer.getXP()).toDouble();
            body.y = (layer.getYP()).toDouble();
            body.grounded = false;
        }
        if (!body.placed) {
            body.y -= foot - originToFoot;
            body.placed = true;
        }
        final int direction = ((body.right ? 1 : 0)) - ((body.left ? 1 : 0));
        if (!body.jump && body.previousJump && body.vy < -jump * jumpReducer) {
            body.vy = -jump * jumpReducer;
        }
        final int steps = JMath.maxInt(1, JMath.toInt32(JMath.ceil(((100 < milliseconds ? 100 : milliseconds)).toDouble() / 8.0)));
        final double dt = ((100 < milliseconds ? 100 : milliseconds)).toDouble() * 0.001 / (steps).toDouble();
        for (int i = 0; i < steps; i++) {
            final double bottom = body.y + foot;
            final double rate = (body.grounded ? ((direction == 0 ? friction : ((body.vx * (direction).toDouble() < 0.0 ? braking : acceleration)))) : airAcceleration);
            if (direction != 0 || body.grounded) {
                body.vx = GDHedgehogMotion.approach(body.vx, (direction).toDouble() * maxSpeed, rate * dt);
            }
            if (body.grounded && body.jump && !body.previousJump) {
                body.vy = -jump;
                body.grounded = false;
            }
            final double dx = body.vx * dt;
            body.x += dx;
            body.vy = JMath.minDouble(fallLimit, body.vy + gravity * dt);
            final double dy = body.vy * dt;
            final double snap = (body.grounded ? JMath.maxDouble(3.0, (dx).abs() + 1.0) : 1.0);
            final double surface = profile.support(body.x + sensor, bottom, snap, JMath.maxDouble(snap, dy));
            if (body.vy >= 0.0 && Double.isFinite(surface)) {
                body.y = surface - foot;
                body.vy = 0.0;
                body.grounded = true;
            } else {
                body.grounded = false;
                body.y += dy;
            }
        }
        anyType.setX(jint(JMath.round(body.x)));
        anyType.setY(jint(JMath.round(body.y)));
        layer.updatePosition();
        final String prefix = "__behavior." + jstr(name) + ".";
        state.variables.set(anyType, jstr(prefix) + "GroundSpeed", body.vx);
        state.variables.set(anyType, jstr(prefix) + "SpeedX", body.vx);
        state.variables.set(anyType, jstr(prefix) + "SpeedY", body.vy);
        state.variables.set(anyType, jstr(prefix) + "IsOnFloor", body.grounded);
        state.variables.set(anyType, jstr(prefix) + "IsJumping", !body.grounded && body.vy < 0.0);
        state.variables.set(anyType, jstr(prefix) + "IsLeftKeyPressed", body.left);
        state.variables.set(anyType, jstr(prefix) + "IsRightKeyPressed", body.right);
        body.previousJump = body.jump;
        body.left = false;
        body.right = false;
        body.jump = false;
    }
}

class Body {
    double x = 0.0;
    double y = 0.0;
    double vx = 0.0;
    double vy = 0.0;
    bool grounded = false;
    bool placed = false;
    bool left = false;
    bool right = false;
    bool jump = false;
    bool previousJump = false;

    // Java field initializers run after the base constructor
    void initFieldsBody() {
        
        
        this.vx = 0.0;
        this.vy = 0.0;
        this.grounded = false;
        this.placed = false;
        this.left = false;
        this.right = false;
        this.jump = false;
        this.previousJump = false;
    }
        

        Body(dynamic layer) {
            this.initFieldsBody();
            this.x = (layer.getXP()).toDouble();
            this.y = (layer.getYP()).toDouble();
        }
}

class Profile {
    late ArrayList edges;

    // Java field initializers run after the base constructor
    void initFieldsProfile() {
        this.edges = ArrayList();
    }
        

        Profile(String encoded) {
            this.initFieldsProfile();
            int index = 0;
            while (index < encoded.length) {
                final List<int> edge = jTagJavaArray('INT', List<int>.filled(4, 0));
                for (int i = 0; i < edge.length; i++) {
                    final int end = JString.indexOf(encoded, 44, index);
                    edge[i] = Integer.parseInt(encoded.substring(index, end));
                    index = jint(end + 1);
                }
                this.edges.add(edge);
            }
        }
        

        double support(double x, double bottom, double above, double below) {
            double nearest = Double.POSITIVE_INFINITY;
            for (int i = 0; i < this.edges.size(); i++) {
                final List<int> edge = this.edges.get(i);
                if (x < (edge[0]).toDouble() || x >= (edge[2]).toDouble()) {
                    continue;
                }
                final double y = (edge[1]).toDouble() + (x - (edge[0]).toDouble()) * (jint((edge[3] - (edge[1] as int)))).toDouble() / (jint((edge[2] - (edge[0] as int)))).toDouble();
                if (bottom - above <= y && y <= bottom + below) {
                    nearest = JMath.minDouble(nearest, y);
                }
            }
            return nearest;
        }
}

