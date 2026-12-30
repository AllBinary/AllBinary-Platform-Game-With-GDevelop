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

@:allow(org.allbinary.game.canvas) class GDPhysicsWorld_Entry {
    public final body : Body;
    public final config : GDPhysicsWorld_Config;
    public var x : Int;
    public var y : Int;
    @:jshort public var angle : Int;
    public var seen : Int = 0;
    public var dragId : Int = 0;
    public var dragPointer : Int = GDInstructionState.NO_PHYSICS_POINTER;
    public var trackingContacts : Bool = false;
    public final contacts : GDPhysicsContacts = new GDPhysicsContacts();
    public function new(body : Body, config : GDPhysicsWorld_Config, anyType : GDObject) {
        this.body = body;
        this.config = config;
        this.x = anyType.X();
        this.y = anyType.Y();
        this.angle = anyType.Angle();
    }

}

