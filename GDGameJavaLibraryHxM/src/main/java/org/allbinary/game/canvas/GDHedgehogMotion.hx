// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.IdentityHashMap;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;

// Fixed-step ground and air motion on a Tiled polygon profile. 
@:allow(org.allbinary.game.canvas) class GDHedgehogMotion {
    private final bodies : IdentityHashMap<GDGameLayer, GDHedgehogMotion_Body> = new IdentityHashMap();
    private function body(layer : GDGameLayer) : GDHedgehogMotion_Body {
        if (!this.bodies.containsKey(layer)) {
            this.bodies.put(layer, new GDHedgehogMotion_Body(layer));
        }
        return this.bodies.get(layer);
    }

    public function reset() : Void {
        this.bodies.clear();
    }

    public function control(layer : GDGameLayer, control : String) : Void {
        final body : GDHedgehogMotion_Body = this.body(layer);
        if (("Left" == control)) {
            body.left = true;
        } else if (("Right" == control)) {
            body.right = true;
        } else if (("Jump" == control)) {
            body.jump = true;
        }
    }

    private static function approach(value : Float, target : Float, change : Float) : Float {
        return (value < target ? jre.lang.JavaMath.dmin(target, value + change) : jre.lang.JavaMath.dmax(target, value - change));
    }

    // throws Exception
    public function step(layer : GDGameLayer, state : GDInstructionState, profile : GDHedgehogMotion_Profile, milliseconds : haxe.Int64, name : String, controls : Bool, gravity : Float, jump : Float, maxSpeed : Float, fallLimit : Float, acceleration : Float, airAcceleration : Float, friction : Float, braking : Float, jumpReducer : Float, originToFoot : Float, sensor : Float) : Void {
        final body : GDHedgehogMotion_Body = this.body(layer);
        final anyType : GDObject = layer.gdObject;
        final foot : Float = jre.lang.JavaNumber.toFloat(anyType.height);
        if (controls) {
            jre.lang.JavaField.op(body.left |= state.held("Left"));
            jre.lang.JavaField.op(body.right |= state.held("Right"));
            jre.lang.JavaField.op(body.jump |= state.held("Space"));
        }
        if (jre.lang.JavaMath.roundF(body.x) != layer.getXP() || jre.lang.JavaMath.roundF(body.y) != layer.getYP()) {
            body.x = layer.getXP();
            body.y = layer.getYP();
            body.grounded = false;
        }
        if (!body.placed) {
            jre.lang.JavaField.op(body.y -= foot - originToFoot);
            body.placed = true;
        }
        final direction : Int = ((body.right ? 1 : 0)) - ((body.left ? 1 : 0));
        if (!body.jump && body.previousJump && body.vy < -jump * jumpReducer) {
            body.vy = -jump * jumpReducer;
        }
        final steps : Int = jre.lang.JavaMath.imax(1, jre.lang.JavaMath.d2i(Math.fceil(jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min(100, milliseconds)) /8.0)));
        final dt : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min(100, milliseconds)) *0.001 / steps;
        for (i in 0...steps) {
            final bottom : Float = body.y + foot;
            final rate : Float = (body.grounded ? ((direction == 0 ? friction : ((body.vx * direction < 0 ? braking : acceleration)))) : airAcceleration);
            if (direction != 0 || body.grounded) {
                body.vx = GDHedgehogMotion.approach(body.vx, direction * maxSpeed, rate * dt);
            }
            if (body.grounded && body.jump && !body.previousJump) {
                body.vy = -jump;
                body.grounded = false;
            }
            final dx : Float = jre.lang.JavaNumber.toFloat(body.vx) *dt;
            jre.lang.JavaField.op(body.x += dx);
            body.vy = jre.lang.JavaMath.min(fallLimit, body.vy + gravity * dt);
            final dy : Float = jre.lang.JavaNumber.toFloat(body.vy) *dt;
            final snap : Float = (body.grounded ? jre.lang.JavaMath.dmax(3, jre.lang.JavaMath.dabs(dx) + 1.0) : 1);
            final surface : Float = jre.lang.JavaNumber.toFloat(profile.support(body.x + sensor, bottom, snap, jre.lang.JavaMath.dmax(snap, dy)));
            if (body.vy >= 0 && Math.isFinite(surface)) {
                body.y = surface - foot;
                body.vy = 0;
                body.grounded = true;
            } else {
                body.grounded = false;
                jre.lang.JavaField.op(body.y += dy);
            }
        }
        anyType.setX_int(jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(body.x)));
        anyType.setY_int(jre.lang.JavaNumber.toInt(jre.lang.JavaMath.roundF(body.y)));
        layer.updatePosition();
        final prefix : String = "__behavior." + name + ".";
        state.variables.set(anyType, prefix + "GroundSpeed", body.vx);
        state.variables.set(anyType, prefix + "SpeedX", body.vx);
        state.variables.set(anyType, prefix + "SpeedY", body.vy);
        state.variables.set(anyType, prefix + "IsOnFloor", body.grounded);
        state.variables.set(anyType, prefix + "IsJumping", !body.grounded && body.vy < 0);
        state.variables.set(anyType, prefix + "IsLeftKeyPressed", body.left);
        state.variables.set(anyType, prefix + "IsRightKeyPressed", body.right);
        body.previousJump = body.jump;
        body.left = false;
        body.right = false;
        body.jump = false;
    }

    public function new() {
    }
}

