// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.IdentityHashMap;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.util.BasicArrayList;

@:allow(org.allbinary.game.canvas) class GDFlock_Bird {
    public var x : Float = 0.0;
    public var y : Float = 0.0;
    public var vx : Float = 0.0;
    public var vy : Float = 0.0;
    public var ax : Float = 0.0;
    public var ay : Float = 0.0;
    public var requestX : Float = 0.0;
    public var requestY : Float = 0.0;
    public var speed : Float = 360.0;
    public var acceleration : Float = 360.0;
    public var cohesion : Float = 1.0;
    public var separation : Float = 10.0;
    public var alignment : Float = 1.0;
    public var cohesionRadius : Float = 64.0;
    public var separationRadius : Float = 32.0;
    public var alignmentRadius : Float = 48.0;
    public var rotate : Bool = true;
    public var configured : Bool = false;
    public var changed : Int = 0;
    public function point(dx : Float, dy : Float, weight : Float) : Void {
        final length : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(dx, dy)
            );
        if (length > 0.0) {
            this.requestX += weight * dx / length;
            this.requestY += weight * dy / length;
        }
    }

    public function steer(neighbors : haxe.ds.Vector<GDFlock_Bird>, size : Int) : Void {
        var separateX : Float = 0.0;
        var separateY : Float = 0.0;
        var alignX : Float = 0.0;
        var alignY : Float = 0.0;
        var gatherX : Float = 0.0;
        var gatherY : Float = 0.0;
        final close : Float = this.separationRadius * this.separationRadius;
        final parallel : Float = this.alignmentRadius * this.alignmentRadius;
        final gather : Float = this.cohesionRadius * this.cohesionRadius;
        for (i in 0...size) {
            final other : GDFlock_Bird = neighbors[i];
            if (other == this) {
                continue;
            }
            final dx : Float = jre.lang.JavaNumber.toFloat(other.x) -this.x;
            final dy : Float = jre.lang.JavaNumber.toFloat(other.y) -this.y;
            final distance : Float = dx * dx + dy * dy;
            if (distance < close && distance > 0.0) {
                separateX -= dx / distance;
                separateY -= dy / distance;
            }
            if (distance < parallel) {
                alignX += jre.lang.JavaNumber.toFloat(other.vx);
                alignY += jre.lang.JavaNumber.toFloat(other.vy);
            }
            if (distance < gather) {
                gatherX += dx;
                gatherY += dy;
            }
        }
        this.point(separateX, separateY, this.separation);
        this.point(alignX, alignY, this.alignment);
        this.point(gatherX, gatherY, this.cohesion);
        final desired : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(this.requestX, this.requestY)
            );
        final factor : Float = (desired > 0.0 ? this.speed / desired : 0);
        this.ax = this.requestX * factor - this.vx;
        this.ay = this.requestY * factor - this.vy;
        final length : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(this.ax, this.ay)
            );
        if (length > this.acceleration) {
            this.ax *= this.acceleration / length;
            this.ay *= this.acceleration / length;
        }
        this.requestX = 0.0;
        this.requestY = 0.0;
    }

    // throws Exception
    public function move(layer : GDGameLayer, seconds : Float) : Void {
        final oldX : Float = this.vx;
        final oldY : Float = this.vy;
        this.vx += this.ax * seconds;
        this.vy += this.ay * seconds;
        final length : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(this.vx, this.vy)
            );
        if (length > this.speed) {
            this.vx *= this.speed / length;
            this.vy *= this.speed / length;
        }
        this.x += (oldX + this.vx) * seconds * 0.5;
        this.y += (oldY + this.vy) * seconds * 0.5;
        final anyType : GDObject = layer.gdObject;
        anyType.setX_int((jre.lang.JavaMath.roundD(this.x)).low);
        anyType.setY_int((jre.lang.JavaMath.roundD(this.y)).low);
        if (this.rotate && length > 0.0) {
            final heading : Int = (((jre.lang.JavaNumber.toInt(jre.lang.JavaMath.floorMod((jre.lang.JavaMath.roundD(((Math.atan2(this.vy, this.vx)) * 180 / Math.PI))).low, 360)
            )) << 16) >> 16);
            if (layer.worldImage.length > 0) {
                anyType.setAngle_short(heading);
            } else {
                anyType.setAngle_short_GDGameLayer(heading, layer);
            }
        }
        layer.updatePosition();
    }

    public function new() {
    }
}

