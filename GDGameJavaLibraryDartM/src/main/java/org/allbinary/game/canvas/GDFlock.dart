// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/IdentityHashMap.dart';
import 'package:allbinary/java/util/WeakHashMap.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';

// Integrates one flock per object collection. All steering uses the same pre-step positions. 
class GDFlock {
    late WeakHashMap flock;
    late IdentityHashMap stepped;
    late List<Bird?> birds;

    // Java field initializers run after the base constructor
    void initFieldsGDFlock() {
    this.flock = WeakHashMap();
    this.stepped = IdentityHashMap();
    this.birds = List<Bird?>.filled(0, null);
    }

    GDFlock() {
        this.initFieldsGDFlock();
    }
    

    Bird bird(dynamic layer) {
        if (!this.flock.containsKey(layer)) {
            final Bird bird = Bird();
            bird.x = (layer.getXP()).toDouble();
            bird.y = (layer.getYP()).toDouble();
            this.flock.put(layer, bird);
        }
        return this.flock.get(layer);
    }
    

    void set(dynamic layer, dynamic key, double value) {
        final Bird bird = this.bird(layer);
        bird.changed |= GDFlock.settingMask(key);
        GDFlock.apply(bird, key, value);
    }
    

    static int settingMask(dynamic key) {
        switch (key) {
            case "MaxSpeed":
                return 1;
            case "MaxAcceleration":
                return 2;
            case "AlignmentWeight":
                return 4;
            case "SeparationWeight":
                return 8;
            case "CohesionWeight":
                return 16;
            case "AlignmentRadius":
                return 32;
            case "SeparationRadius":
                return 64;
            case "CohesionRadius":
                return 128;
            default:
                return 0;
        }
    }
    

    bool needsConfiguration(GDGameLayer layer) {
        return !this.bird(layer).configured;
    }
    

    void initial(GDGameLayer layer, String key, double value) {
        final Bird bird = this.bird(layer);
        if ((bird.changed & GDFlock.settingMask(key)) == 0) {
            GDFlock.apply(bird, key, value);
        }
    }
    

    static void apply(Bird bird, dynamic key, double value) {
        switch (key) {
            case "MaxSpeed":
                bird.speed = JMath.maxDouble(0.0, value);
                break;
            case "MaxAcceleration":
                bird.acceleration = JMath.maxDouble(0.0, value);
                break;
            case "AlignmentWeight":
                bird.alignment = value;
                break;
            case "SeparationWeight":
                bird.separation = value;
                break;
            case "CohesionWeight":
                bird.cohesion = value;
                break;
            case "AlignmentRadius":
                bird.alignmentRadius = JMath.maxDouble(0.0, value);
                break;
            case "SeparationRadius":
                bird.separationRadius = JMath.maxDouble(0.0, value);
                break;
            case "CohesionRadius":
                bird.cohesionRadius = JMath.maxDouble(0.0, value);
                break;
        }
    }
    

    void seek([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone, dynamic p3 = jnone]) {
        if (!identical(p2, jnone) && identical(p3, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && jMatchesJavaReference<GDGameLayer>(p1) && p2 is double) {
            this.seek$3(p0, p1, p2);
            return;
        }
        if (!identical(p3, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && p1 is double && p2 is double && p3 is double) {
            this.seek$4(p0, p1, p2, p3);
            return;
        }
        throw JException('NoSuchMethodError', 'seek');
    }

    void seek$3(GDGameLayer layer, GDGameLayer target, double weight) {
        this.seek(layer, (target.gdObject.CenterX()).toDouble(), (target.gdObject.CenterY()).toDouble(), weight);
    }
    

    void seek$4(GDGameLayer layer, double x, double y, double weight) {
        this.bird(layer).point(x - (layer.gdObject.CenterX()).toDouble(), y - (layer.gdObject.CenterY()).toDouble(), weight);
    }
    

    void avoid(GDGameLayer layer, double x, double y, double radius, double weight) {
        final Bird bird = this.bird(layer);
        final double speed = JMath.hypot(bird.vx, bird.vy);
        if (speed == 0.0 || radius <= 0.0) {
            return;
        }
        final double dx = x - (layer.gdObject.CenterX()).toDouble();
        final double dy = y - (layer.gdObject.CenterY()).toDouble();
        final double distance = (bird.vy * dx - bird.vx * dy) / speed;
        if (distance > 0.0 && distance < radius) {
            bird.point(-dy, dx, weight);
        } else if (distance < 0.0 && distance > -radius) {
            bird.point(dy, -dx, weight);
        }
    }
    

    void step(BasicArrayList layers, int frame, int elapsed, bool rotate) {
        if (this.stepped.containsKey(layers) && this.stepped.get(layers) == frame) {
            return;
        }
        this.stepped.put(layers, frame);
        final int size = layers.size();
        if (this.birds.length < size) {
            this.birds = List<Bird?>.filled(size, null);
        }
        for (int i = 0; i < size; i++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(i));
            final Bird bird = this.bird(layer);
            if (layer.getXP() != JMath.round(bird.x)) {
                bird.x = (layer.getXP()).toDouble();
            }
            if (layer.getYP() != JMath.round(bird.y)) {
                bird.y = (layer.getYP()).toDouble();
            }
            bird.rotate = rotate;
            bird.configured = true;
            this.birds[i] = bird;
        }
        for (int i = 0; i < size; i++) {
            this.birds[i]!.steer(this.birds, size);
        }
        final double seconds = ((0 > elapsed ? 0 : elapsed)).toDouble() * 0.001;
        for (int i = 0; i < size; i++) {
            this.birds[i]!.move(jJavaCast<GDGameLayer>(layers.get(i)), seconds);
        }
    }
    

    void remove(dynamic layer) {
        this.flock.remove(layer);
    }
    

    void clear() {
        this.flock.clear();
        this.stepped.clear();
        this.birds = List<Bird?>.filled(0, null);
    }
}

class Bird {
    double x = 0.0;
    double y = 0.0;
    double vx = 0.0;
    double vy = 0.0;
    double ax = 0.0;
    double ay = 0.0;
    double requestX = 0.0;
    double requestY = 0.0;
    double speed = 0.0;
    double acceleration = 0.0;
    double cohesion = 0.0;
    double separation = 0.0;
    double alignment = 0.0;
    double cohesionRadius = 0.0;
    double separationRadius = 0.0;
    double alignmentRadius = 0.0;
    bool rotate = false;
    bool configured = false;
    int changed = 0;

    // Java field initializers run after the base constructor
    void initFieldsBird() {
        this.x = 0.0;
        this.y = 0.0;
        this.vx = 0.0;
        this.vy = 0.0;
        this.ax = 0.0;
        this.ay = 0.0;
        this.requestX = 0.0;
        this.requestY = 0.0;
        this.speed = 360.0;
        this.acceleration = 360.0;
        this.cohesion = 1.0;
        this.separation = 10.0;
        this.alignment = 1.0;
        this.cohesionRadius = 64.0;
        this.separationRadius = 32.0;
        this.alignmentRadius = 48.0;
        this.rotate = true;
        this.configured = false;
        this.changed = 0;
    }

    Bird() {
        this.initFieldsBird();
    }
        

        void point(double dx, double dy, double weight) {
            final double length = JMath.hypot(dx, dy);
            if (length > 0.0) {
                this.requestX += weight * dx / length;
                this.requestY += weight * dy / length;
            }
        }
        

        void steer(List<Bird?> neighbors, int size) {
            double separateX = 0.0;
            double separateY = 0.0;
            double alignX = 0.0;
            double alignY = 0.0;
            double gatherX = 0.0;
            double gatherY = 0.0;
            final double close = this.separationRadius * this.separationRadius;
            final double parallel = this.alignmentRadius * this.alignmentRadius;
            final double gather = this.cohesionRadius * this.cohesionRadius;
            for (int i = 0; i < size; i++) {
                final Bird other = neighbors[i]!;
                if (identical(other, this)) {
                    continue;
                }
                final double dx = other.x - this.x;
                final double dy = other.y - this.y;
                final double distance = dx * dx + dy * dy;
                if (distance < close && distance > 0.0) {
                    separateX -= dx / distance;
                    separateY -= dy / distance;
                }
                if (distance < parallel) {
                    alignX += other.vx;
                    alignY += other.vy;
                }
                if (distance < gather) {
                    gatherX += dx;
                    gatherY += dy;
                }
            }
            this.point(separateX, separateY, this.separation);
            this.point(alignX, alignY, this.alignment);
            this.point(gatherX, gatherY, this.cohesion);
            final double desired = JMath.hypot(this.requestX, this.requestY);
            final double factor = (desired > 0.0 ? this.speed / desired : 0.0);
            this.ax = this.requestX * factor - this.vx;
            this.ay = this.requestY * factor - this.vy;
            final double length = JMath.hypot(this.ax, this.ay);
            if (length > this.acceleration) {
                this.ax *= this.acceleration / length;
                this.ay *= this.acceleration / length;
            }
            this.requestX = 0.0;
            this.requestY = 0.0;
        }
        

        void move(dynamic layer, double seconds) {
            final double oldX = this.vx;
            final double oldY = this.vy;
            this.vx += this.ax * seconds;
            this.vy += this.ay * seconds;
            final double length = JMath.hypot(this.vx, this.vy);
            if (length > this.speed) {
                this.vx *= this.speed / length;
                this.vy *= this.speed / length;
            }
            this.x += (oldX + this.vx) * seconds * 0.5;
            this.y += (oldY + this.vy) * seconds * 0.5;
            final GDObject anyType = layer.gdObject;
            anyType.setX(jint(JMath.round(this.x)));
            anyType.setY(jint(JMath.round(this.y)));
            if (this.rotate && length > 0.0) {
                final int heading = jshort(JMath.floorMod(jint(JMath.round(JMath.toDegrees(JMath.atan2(this.vy, this.vx)))), 360));
                if (layer.worldImage.length > 0) {
                    anyType.setAngle(heading);
                } else {
                    anyType.setAngle(heading, layer);
                }
            }
            layer.updatePosition();
        }
}

