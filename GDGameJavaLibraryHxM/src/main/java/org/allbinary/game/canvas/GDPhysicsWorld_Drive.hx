// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import jre.util.IdentityHashMap;
import jre.util.Iterator;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.util.BasicArrayList;
import org.jbox2d.collision.shapes.CircleShape;
import org.jbox2d.collision.shapes.PolygonShape;
import org.jbox2d.common.Vec2;
import org.jbox2d.dynamics.Body;
import org.jbox2d.dynamics.BodyDef;
import org.jbox2d.dynamics.BodyType;
import org.jbox2d.dynamics.FixtureDef;
import org.jbox2d.dynamics.World;
import org.jbox2d.dynamics.joints.FrictionJointDef;
import org.jbox2d.dynamics.joints.GearJointDef;
import org.jbox2d.dynamics.joints.Joint;
import org.jbox2d.dynamics.joints.PrismaticJoint;
import org.jbox2d.dynamics.joints.RevoluteJoint;
import org.jbox2d.dynamics.joints.WheelJoint;
import org.jbox2d.dynamics.joints.MouseJoint;
import org.jbox2d.dynamics.joints.MouseJointDef;
import org.jbox2d.dynamics.joints.RevoluteJointDef;

// collision filtering, while a bounded impulse follows the requested relative pose.
@:allow(org.allbinary.game.canvas) class GDPhysicsWorld_Drive {
    public final offset : Vec2;
    public var angle : Float;
    public var force : Float;
    public var torque : Float;
    public var correction : Float;
    public function new(data : GDInstruction, scale : Float) {
        this.offset = Vec2.of(jre.lang.JavaNumber.toFloat(data.n(3)) / scale, jre.lang.JavaNumber.toFloat(data.n(4)) / scale);
        this.angle = ((data.n(5)) * Math.PI / 180);
        this.force = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, data.n(6)));
        this.torque = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, data.n(7)));
        this.correction = (jre.lang.JavaString.length(data.p(8)) == 0 ? 0.3 : jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.max(0, jre.lang.JavaMath.min(1, data.n(8)))));
    }

    public function step(joint : Joint, dt : Float) : Void {
        final a : Body = joint.getBodyA();
        final b : Body = joint.getBodyB();
        final target : Vec2 = a.getWorldPoint(this.offset);
        final error : Vec2 = target.sub(b.getPosition());
        final desired : Vec2 = error.mulLocal(this.correction / dt).addLocal(a.getLinearVelocityFromWorldPoint(target)).subLocal(b.getLinearVelocity());
        final speed : Float = jre.lang.JavaNumber.toFloat(desired.normalize());
        final arm : Float = jre.lang.JavaNumber.toFloat(Vec2.cross(target.sub(a.getWorldCenter()), desired));
        final inverse : Float = a.m_invMass + b.m_invMass + arm * arm* jre.lang.JavaNumber.toFloat(a.m_invI);
        if (inverse > 0.0 && speed > 0.0) {
            final impulse : Vec2 = desired.mulLocal(jre.lang.JavaMath.dmin(this.force * dt, speed / inverse));
            b.applyLinearImpulse(impulse, b.getWorldCenter());
            a.applyLinearImpulse(impulse.negate(), target);
        }
        final angularInverse : Float = a.m_invI + b.m_invI;
        if (angularInverse > 0.0) {
            final delta : Float = a.getAngle() + this.angle - b.getAngle();
            final required : Float = (delta * this.correction / dt + a.getAngularVelocity() - b.getAngularVelocity()) / angularInverse;
            final impulse : Float = jre.lang.JavaMath.dmax(-this.torque * dt, jre.lang.JavaMath.dmin(this.torque * dt, required));
            b.applyAngularImpulse(impulse);
            a.applyAngularImpulse(-impulse);
        }
    }

}

