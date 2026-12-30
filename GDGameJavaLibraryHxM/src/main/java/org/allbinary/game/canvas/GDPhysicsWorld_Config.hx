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

@:allow(org.allbinary.game.canvas) class GDPhysicsWorld_Config {
    public var activationName : String = "";
    public final body : BodyDef = new BodyDef();
    public final fixture : FixtureDef = new FixtureDef();
    public final anchors : HashMap<String, Vec2> = new HashMap<String, Vec2>();
    public var circle : Bool = false;
    public var width : Float = 0.0;
    public var height : Float = 0.0;
    public var offsetX : Float = 0.0;
    public var offsetY : Float = 0.0;
    public var draggable : Bool = false;
    public var button : String = "Left";
    public var force : Float = 0.0;
    public var frequency : Float = 0.0;
    public var damping : Float = 0.0;
    public function new() {
    }
}

