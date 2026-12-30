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
using StringTools;
using jre.lang.JavaStringMethods;

// One Box2D world per active scene. Only layouts with Physics2 request this class. 
@:allow(org.allbinary.game.canvas) class GDPhysicsWorld {
    private final pool : GDPhysicsPool = new GDPhysicsPool();
    private final world : World;
    private final fixed : Body;
    private final bodies : IdentityHashMap<GDGameLayer, GDPhysicsWorld_Entry> = new IdentityHashMap<GDGameLayer, GDPhysicsWorld_Entry>();
    private final contactQueries : ArrayList<GDPhysicsWorld_Entry> = new ArrayList<GDPhysicsWorld_Entry>();
    private final joints : HashMap<Null<Int>, Joint> = new HashMap<Null<Int>, Joint>();
    private final cameraTargets : HashMap<String, GDGameLayer> = new HashMap<String, GDGameLayer>();
    public function followCamera(name : String, layer : GDGameLayer) : Void {
        this.cameraTargets.put(name, layer);
    }

    private final templates : HashMap<String, GDPhysicsWorld_Config> = new HashMap<String, GDPhysicsWorld_Config>();
    private var sequence : Int = 0;
    private var scale : Float = 100.0;
    private var rate : Float = 1.0;
    public function timeScale(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.timeScale_();
        }
        if (args.length == 1) {
            this.timeScale_double(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: timeScale");
    }

    public function timeScale_() : Float {
        return this.rate;
    }

    public function timeScale_double(rate : Float) : Void {
        if (rate >= 0.0) {
            this.rate = rate;
        }
    }

    public function gravity(x : Float, y : Float) : Void {
        this.world.setGravity(Vec2.of(x, y));
        for (jforeachN67280 in jre.lang.JavaIterable.of(this.bodies.values())) {
            var entry : GDPhysicsWorld_Entry = jforeachN67280;
            entry.body.setAwake(true);
        }
    }

    private var frame : Int = 0;
    public function ready() : Bool {
        return this.frame > 0;
    }

    public function restorePlacement(layer : GDGameLayer) : Void {
        if (!this.bodies.containsKey(layer)) {
            return;
        }
        final entry : GDPhysicsWorld_Entry = this.bodies.get(layer);
        final anyType : GDObject = layer.gdObject;
        entry.x = anyType.X();
        entry.y = anyType.Y();
        entry.angle = anyType.Angle();
        entry.body.setTransform(this.center(anyType), ((entry.angle) * Math.PI / 180));
        entry.body.setLinearVelocity(new Vec2());
        entry.body.setAngularVelocity(0);
        entry.body.setAwake(true);
    }

    public function begin(scale : Float, gravityX : Float, gravityY : Float) : Void {
        this.cameraTargets.clear();
        if (this.frame == 0) {
            this.scale = (scale > 0.0 ? scale : 100);
            this.world.setGravity(Vec2.of(gravityX, gravityY));
            this.world.setAutoClearForces(false);
        }
        this.frame++;
    }

    // throws Exception
    public function bind(layers : BasicArrayList, name : String, bodyType : String, shape : String, width : Float, height : Float, offsetX : Float, offsetY : Float, density : Float, friction : Float, restitution : Float, gravityScale : Float, linearDamping : Float, angularDamping : Float, fixedRotation : Bool, bullet : Bool, canSleep : Bool, category : Int, mask : Int, draggable : Bool, button : String, force : Float, frequency : Float, damping : Float) : Void {
        if (!this.templates.containsKey(name)) {
            final config : GDPhysicsWorld_Config = new GDPhysicsWorld_Config();
            config.body.type = (("Static" == bodyType) ? BodyType.STATIC : (("Kinematic" == bodyType) ? BodyType.KINEMATIC : BodyType.DYNAMIC));
            config.body.bullet = bullet;
            config.body.fixedRotation = fixedRotation;
            config.body.allowSleep = canSleep;
            config.body.gravityScale = gravityScale;
            config.body.linearDamping = linearDamping;
            config.body.angularDamping = angularDamping;
            config.fixture.filter.categoryBits = category;
            config.fixture.filter.maskBits = mask;
            config.fixture.density = jre.lang.JavaMath.dmax(0, density);
            config.fixture.friction = jre.lang.JavaMath.dmax(0, friction);
            config.fixture.restitution = jre.lang.JavaMath.dmax(0, restitution);
            config.circle = ("Circle" == shape);
            config.width = width;
            config.height = height;
            config.offsetX = offsetX;
            config.offsetY = offsetY;
            config.draggable = draggable;
            config.button = button;
            config.force = force;
            config.frequency = frequency;
            config.damping = damping;
            this.templates.put(name, config);
        }
        for (i in 0...layers.size()) {
            final layer : GDGameLayer = (cast layers.get(i) : GDGameLayer);
            if (layer.isDestroyed()) {
                continue;
            }
            final entry : GDPhysicsWorld_Entry = this.attach(layer, name);
            final anyType : GDObject = layer.gdObject;
            entry.seen = this.frame;
            if (entry.x != anyType.X() || entry.y != anyType.Y() || entry.angle != anyType.Angle()) {
                entry.body.setTransform(this.center(anyType), ((anyType.Angle()) * Math.PI / 180));
                entry.body.setAwake(true);
            }
        }
    }

    public function configureActivation(anyType : String, behavior : String) : Void {
        this.templates.get(anyType).activationName = behavior;
    }

    public function anchor(anyType : String, point : String, x : Float, y : Float) : Void {
        if (this.frame == 1) {
            this.templates.get(anyType).anchors.put(point, Vec2.of(x, y));
        }
    }

    public function hasAnchor(layer : GDGameLayer, name : String) : Bool {
        return this.bodies.containsKey(layer) && (this.bodies.get(layer).config.anchors.containsKey(name) || ("Centre".toLowerCase() == name.toLowerCase()) || ("Center".toLowerCase() == name.toLowerCase()));
    }

    public function anchorValue(layer : GDGameLayer, name : String, horizontal : Bool) : Float {
        final entry : GDPhysicsWorld_Entry = this.bodies.get(layer);
        final anyType : GDObject = layer.gdObject;
        if (!entry.config.anchors.containsKey(name)) {
            return (horizontal ? anyType.CenterX() : anyType.CenterY());
        }
        final point : Vec2 = entry.config.anchors.get(name);
        final local : Vec2 = this.point(cast (jre.lang.JavaNumber.toFloat(point.x * jre.lang.JavaMath.abs(anyType.scaleX)) -jre.lang.JavaNumber.toFloat(anyType.width) *0.5), cast (jre.lang.JavaNumber.toFloat(point.y * jre.lang.JavaMath.abs(anyType.scaleY)) -jre.lang.JavaNumber.toFloat(anyType.height) *0.5));
        final worldPoint : Vec2 = entry.body.getWorldPoint(local);
        return this.scale * ((horizontal ? worldPoint.x : worldPoint.y));
    }

    private function point(x : Float, y : Float) : Vec2 {
        return Vec2.of((x / this.scale), (y / this.scale));
    }

    private function center(anyType : GDObject) : Vec2 {
        return this.point(anyType.X() + jre.lang.JavaNumber.toFloat(anyType.width) *0.5, anyType.Y() + jre.lang.JavaNumber.toFloat(anyType.height) *0.5);
    }

    private function attach(layer : GDGameLayer, name : String) : GDPhysicsWorld_Entry {
        if (this.bodies.containsKey(layer)) {
            return this.bodies.get(layer);
        }
        final config : GDPhysicsWorld_Config = this.templates.get(name);
        if (config == null) {
            throw new IllegalStateException("Missing Physics2 definition " + name);
        }
        final anyType : GDObject = layer.gdObject;
        config.body.position.set(this.center(anyType));
        config.body.angle = ((anyType.Angle()) * Math.PI / 180);
        final body : Body = this.world.createBody(config.body);
        if (config.circle) {
            final circle : CircleShape = new CircleShape();
            circle.m_p.set(this.point(config.offsetX, config.offsetY));
            final radius : Float = (config.width > 0 ? config.width : (anyType.width + anyType.height) * 0.25);
            circle.m_radius = (jre.lang.JavaMath.dmax(0.1, radius) / this.scale);
            config.fixture.shape = circle;
        } else {
            final rectangle : PolygonShape = new PolygonShape();
            final w : Float = (config.width > 0 ? config.width : anyType.width);
            final h : Float = (config.height > 0 ? config.height : anyType.height);
            rectangle.setAsOrientedBox((jre.lang.JavaMath.dmax(0.1, w) * 0.5 / this.scale), (jre.lang.JavaMath.dmax(0.1, h) * 0.5 / this.scale), this.point(config.offsetX, config.offsetY), 0);
            config.fixture.shape = rectangle;
        }
        body.createFixture(config.fixture);
        final entry : GDPhysicsWorld_Entry = new GDPhysicsWorld_Entry(body, config, anyType);
        entry.seen = this.frame;
        this.bodies.put(layer, entry);
        return entry;
    }

    private final drives : IdentityHashMap<Joint, GDPhysicsWorld_Drive> = new IdentityHashMap<Joint, GDPhysicsWorld_Drive>();
    // throws Exception
    public function connect(type : String, first : GDGameLayer, second : GDGameLayer, data : GDInstruction) : Int {
        if (first == second) {
            return 0;
        }
        final a : Body = this.body(first);
        final b : Body = this.body(second);
        if ((type == "Physics2::AddMotorJoint")) {
            final link : FrictionJointDef = new FrictionJointDef();
            link.bodyA = a;
            link.bodyB = b;
            link.collideConnected = GDPhysicsJoints.enabled(data.p(9));
            final drive : GDPhysicsWorld_Drive = new GDPhysicsWorld_Drive(data, this.scale);
            final handle : Joint = this.world.createJoint(link);
            this.drives.put(handle, drive);
            return this.add(handle);
        }
        return this.add(this.world.createJoint(GDPhysicsJoints.create(type, a, b, data, this.scale)));
    }

    // throws Exception
    public function gear(data : GDInstruction) : Int {
        final first : Joint = this.joints.get(jre.lang.JavaNumber.toInt(data.n(2)));
        final second : Joint = this.joints.get(jre.lang.JavaNumber.toInt(data.n(3)));
        if (first == second || !(Std.isOfType(first, RevoluteJoint) || Std.isOfType(first, PrismaticJoint)) || !(Std.isOfType(second, RevoluteJoint) || Std.isOfType(second, PrismaticJoint))) {
            return 0;
        }
        final gear : GearJointDef = new GearJointDef();
        gear.joint1 = first;
        gear.joint2 = second;
        gear.bodyA = first.getBodyB();
        gear.bodyB = second.getBodyB();
        gear.ratio = (jre.lang.JavaString.length(data.p(4)) == 0 ? 1 : jre.lang.JavaNumber.toFloat(data.n(4)));
        gear.collideConnected = GDPhysicsJoints.enabled(data.p(5));
        return this.add(this.world.createJoint(gear));
    }

    private var inverseStep : Float = 60.0;
    public function sleeping(layer : GDGameLayer) : Bool {
        return this.bodies.containsKey(layer) && !this.body(layer).isAwake();
    }

    public function firstJointBody(layer : GDGameLayer, id : Int) : Bool {
        return this.joints.containsKey(id) && this.bodies.containsKey(layer) && this.joints.get(id).getBodyA() == this.body(layer);
    }

    // throws Exception
    public function changeGravityY(data : GDInstruction) : Void {
        this.gravity(this.world.getGravity().x, data.speedValue(this.world.getGravity().y, 2));
    }

    public function jointValue(property : String, id : Int) : Float {
        final joint : Joint = this.joints.get(id);
        if (this.drives.containsKey(joint)) {
            final drive : GDPhysicsWorld_Drive = this.drives.get(joint);
            if (("MotorJointOffsetX" == property)) {
                return jre.lang.JavaNumber.toFloat(drive.offset.x) *this.scale;
            }
            if (("MotorJointOffsetY" == property)) {
                return jre.lang.JavaNumber.toFloat(drive.offset.y) *this.scale;
            }
            if (("MotorJointAngularOffset" == property)) {
                return ((drive.angle) * 180 / Math.PI);
            }
            if (("MotorJointMaxForce" == property)) {
                return jre.lang.JavaNumber.toFloat(drive.force);
            }
            if (("MotorJointMaxTorque" == property)) {
                return jre.lang.JavaNumber.toFloat(drive.torque);
            }
            if (("MotorJointCorrectionFactor" == property)) {
                return jre.lang.JavaNumber.toFloat(drive.correction);
            }
            return 0.0;
        }
        return jre.lang.JavaNumber.toFloat(GDPhysicsJointSettings.read(this.joints, joint, property, this.scale, this.inverseStep));
    }

    // throws Exception
    public function adjustJoint(type : String, data : GDInstruction) : Void {
        final id : Int = jre.lang.JavaNumber.toInt(data.n(2));
        if (!this.joints.containsKey(id)) {
            return;
        }
        final joint : Joint = this.joints.get(id);
        final property : String = type.substring("Physics2::".length);
        joint.getBodyA().setAwake(true);
        joint.getBodyB().setAwake(true);
        if (StringTools.startsWith(property, "Enable")) {
            final enabled : Bool = GDPhysicsJoints.enabled(data.p(3));
            if (Std.isOfType(joint, RevoluteJoint)) {
                if ((property == "EnableRevoluteJointLimits")) {
                    ((cast joint : RevoluteJoint)).enableLimit(enabled);
                } else if ((property == "EnableRevoluteJointMotor")) {
                    ((cast joint : RevoluteJoint)).enableMotor(enabled);
                }
            } else if (Std.isOfType(joint, PrismaticJoint)) {
                if ((property == "EnablePrismaticJointLimits")) {
                    ((cast joint : PrismaticJoint)).enableLimit(enabled);
                } else if ((property == "EnablePrismaticJointMotor")) {
                    ((cast joint : PrismaticJoint)).enableMotor(enabled);
                }
            } else if (Std.isOfType(joint, WheelJoint) && (property == "EnableWheelJointMotor")) {
                ((cast joint : WheelJoint)).enableMotor(enabled);
            }
        } else if ((property == "RevoluteJointLimits") && Std.isOfType(joint, RevoluteJoint)) {
            final lower : Float = ((data.n(3)) * Math.PI / 180);
            final upper : Float = ((data.n(4)) * Math.PI / 180);
            if (lower <= upper) {
                ((cast joint : RevoluteJoint)).setLimits(lower, upper);
            }
        } else if ((property == "PrismaticJointLimits") && Std.isOfType(joint, PrismaticJoint)) {
            final lower : Float = jre.lang.JavaNumber.toFloat(data.n(3)) / this.scale;
            final upper : Float = jre.lang.JavaNumber.toFloat(data.n(4)) / this.scale;
            if (lower <= upper) {
                ((cast joint : PrismaticJoint)).setLimits(lower, upper);
            }
        } else if (this.drives.containsKey(joint)) {
            final drive : GDPhysicsWorld_Drive = this.drives.get(joint);
            if ((property == "MotorJointOffset")) {
                drive.offset.setXY(jre.lang.JavaNumber.toFloat(data.n(3)) / this.scale, jre.lang.JavaNumber.toFloat(data.n(4)) / this.scale);
            } else {
                final value : Float = jre.lang.JavaNumber.toFloat(data.speedValue(this.jointValue(property, id), 3));
                if ((property == "MotorJointMaxForce") && value >= 0.0) {
                    drive.force = value;
                } else if ((property == "MotorJointMaxTorque") && value >= 0.0) {
                    drive.torque = value;
                } else if ((property == "MotorJointCorrectionFactor") && value >= 0.0 && value <= 1.0) {
                    drive.correction = value;
                } else if ((property == "MotorJointAngularOffset")) {
                    drive.angle = ((value) * Math.PI / 180);
                }
            }
        } else {
            GDPhysicsJointSettings.update(joint, property, data.speedValue(this.jointValue(property, id), 3), this.scale);
        }
    }

    private function add(joint : Joint) : Int {
        final id : Int = ++this.sequence;
        this.joints.put(id, joint);
        joint.getBodyB().setAwake(true);
        return id;
    }

    public function mouse(layer : GDGameLayer, x : Float, y : Float, force : Float, frequency : Float, damping : Float) : Int {
        final joint : MouseJointDef = new MouseJointDef();
        joint.bodyA = this.fixed;
        joint.bodyB = this.attach(layer, layer.gdObject.name).body;
        joint.target.set(this.point(x, y));
        joint.maxForce = jre.lang.JavaMath.dmax(0, force);
        joint.frequencyHz = (frequency > 0.0 ? frequency : 1);
        joint.dampingRatio = jre.lang.JavaMath.dmax(0, damping);
        return this.add(this.world.createJoint(joint));
    }

    public function target(id : Int, x : Float, y : Float) : Void {
        if (Std.isOfType(this.joints.get(id), MouseJoint)) {
            ((cast this.joints.get(id) : MouseJoint)).setTarget(this.point(x, y));
        }
    }

    public function remove(id : Int) : Void {
        if (this.joints.containsKey(id)) {
            final joint : Joint = this.joints.remove(id);
            this.drives.remove(joint);
            this.world.destroyJoint(joint);
        }
    }

    public function pivot(layer : GDGameLayer, x : Float, y : Float, limit : Bool, reference : Float, lower : Float, upper : Float, motor : Bool, speed : Float, torque : Float) : Int {
        final joint : RevoluteJointDef = new RevoluteJointDef();
        joint.initialize(this.fixed, this.attach(layer, layer.gdObject.name).body, this.point(x, y));
        joint.referenceAngle = ((reference) * Math.PI / 180);
        joint.enableLimit = limit;
        joint.lowerAngle = ((lower) * Math.PI / 180);
        joint.upperAngle = ((upper) * Math.PI / 180);
        joint.enableMotor = motor;
        joint.motorSpeed = ((speed) * Math.PI / 180);
        joint.maxMotorTorque = torque;
        return this.add(this.world.createJoint(joint));
    }

    public function reactionForce(id : Int) : Float {
        if (!this.joints.containsKey(id)) {
            return 0.0;
        }
        final force : Vec2 = new Vec2();
        this.joints.get(id).getReactionForce(60, force);
        return force.length();
    }

    private function body(layer : GDGameLayer) : Body {
        return this.attach(layer, layer.gdObject.name).body;
    }

    public function stationary(layer : GDGameLayer) : Bool {
        return this.body(layer).getType() == BodyType.STATIC;
    }

    public function stationaryMode(layer : GDGameLayer) : Void {
        this.body(layer).setType(BodyType.STATIC);
    }

    public function fixedRotation(layer : GDGameLayer, fixed : Bool) : Void {
        final body : Body = this.body(layer);
        if (body.isFixedRotation() != fixed) {
            if (fixed) {
                body.setAngularVelocity(0);
            }
            body.setFixedRotation(fixed);
            body.setAwake(true);
        }
    }

    public function resizeCircle(layer : GDGameLayer, diameter : Int) : Void {
        final entry : GDPhysicsWorld_Entry = this.bodies.get(layer);
        if (entry == null || !entry.config.circle) {
            return;
        }
        final circle : CircleShape = new CircleShape();
        circle.m_p.set(this.point(entry.config.offsetX, entry.config.offsetY));
        circle.m_radius = (jre.lang.JavaMath.dmax(0.1, diameter * 0.5) / this.scale);
        entry.config.fixture.shape = circle;
        entry.body.destroyFixture(entry.body.getFixtureList());
        entry.body.createFixture(entry.config.fixture);
        entry.body.setTransform(this.center(layer.gdObject), entry.body.getAngle());
    }

    public function velocity(...args : Dynamic) : Dynamic {
        if (args.length == 2) {
            return this.velocity_GDGameLayer_boolean(args[0], args[1]);
        }
        if (args.length == 3) {
            this.velocity_GDGameLayer_double_double(args[0], args[1], args[2]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: velocity");
    }

    public function velocity_GDGameLayer_boolean(layer : GDGameLayer, velocityX : Bool) : Float {
        final v : Vec2 = this.body(layer).getLinearVelocity();
        return ((velocityX ? v.x : v.y)) * this.scale;
    }

    public function velocity_GDGameLayer_double_double(layer : GDGameLayer, x : Float, y : Float) : Void {
        final body : Body = this.body(layer);
        body.setLinearVelocity(this.point(x, y));
        body.setAwake(true);
    }

    public function damping(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            return this.damping_GDGameLayer(args[0]);
        }
        if (args.length == 2) {
            this.damping_GDGameLayer_double(args[0], args[1]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: damping");
    }

    public function damping_GDGameLayer(layer : GDGameLayer) : Float {
        return jre.lang.JavaNumber.toFloat(this.body(layer).getLinearDamping());
    }

    public function damping_GDGameLayer_double(layer : GDGameLayer, value : Float) : Void {
        this.body(layer).setLinearDamping(jre.lang.JavaMath.dmax(0, value));
    }

    public function torque(layer : GDGameLayer, value : Float) : Void {
        this.body(layer).applyTorque(value);
    }

    public function dragging(layer : GDGameLayer) : Bool {
        return this.bodies.containsKey(layer) && this.bodies.get(layer).dragId > 0;
    }

    public function release(layer : GDGameLayer) : Void {
        if (this.dragging(layer)) {
            final entry : GDPhysicsWorld_Entry = this.bodies.get(layer);
            this.remove(entry.dragId);
            entry.dragId = 0;
        }
    }

    public function dragButton(layer : GDGameLayer, name : String) : Void {
        if (this.bodies.containsKey(layer)) {
            this.bodies.get(layer).config.button = name;
        }
    }

    public function dragSetting(layer : GDGameLayer, property : String, value : Float) : Void {
        if (!this.bodies.containsKey(layer)) {
            return;
        }
        final config : GDPhysicsWorld_Config = this.bodies.get(layer).config;
        if (("SetMaxForce" == property)) {
            config.force = value;
        }
        if (("SetFrequency" == property)) {
            config.frequency = value;
        }
        if (("SetDamping" == property)) {
            config.damping = value;
        }
    }

    public function mass(layer : GDGameLayer) : Float {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(layer.gdObject.name)) {
            return 0.0;
        }
        final body : Body = this.body(layer);
        body.setAwake(true);
        return jre.lang.JavaNumber.toFloat(body.getMass());
    }

    public function massCenter(layer : GDGameLayer, horizontal : Bool) : Float {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(layer.gdObject.name)) {
            return (horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY());
        }
        final center : Vec2 = this.body(layer).getWorldCenter();
        return ((horizontal ? center.x : center.y)) * this.scale;
    }

    public function impulseToward(layer : GDGameLayer, magnitude : Float, x : Float, y : Float, px : Float, py : Float) : Void {
        final position : Vec2 = this.body(layer).getPosition();
        final angle : Float = Math.atan2(y / this.scale- jre.lang.JavaNumber.toFloat(position.y), x / this.scale- jre.lang.JavaNumber.toFloat(position.x));
        this.impulseAt(layer, magnitude * Math.cos(angle), magnitude * Math.sin(angle), px, py);
    }

    public function impulseAt(layer : GDGameLayer, x : Float, y : Float, px : Float, py : Float) : Void {
        this.body(layer).applyLinearImpulse(Vec2.of(x, y), this.point(px, py));
    }

    public function forceAt(layer : GDGameLayer, x : Float, y : Float, px : Float, py : Float) : Void {
        this.body(layer).applyForce(Vec2.of(x, y), this.point(px, py));
    }

    public function dynamic_(layer : GDGameLayer) : Void {
        this.attach(layer, layer.gdObject.name).body.setType(BodyType.DYNAMIC);
    }

    public function force(layer : GDGameLayer, strength : Float, x : Float, y : Float, px : Float, py : Float) : Void {
        final body : Body = this.attach(layer, layer.gdObject.name).body;
        final direction : Vec2 = this.point(x, y).sub(body.getPosition());
        if (direction.normalize() > 0) {
            body.applyForce(direction.mulLocal(strength), this.point(px, py));
        }
    }

    public function touching(...args : Dynamic) : Dynamic {
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], GDGameLayer)) && (args[1] == null || Std.isOfType(args[1], ArrayList)) && Std.isOfType(args[2], Bool)) {
            return this.touching_GDGameLayer_ArrayList_boolean(args[0], args[1], args[2]);
        }
        if (args.length == 3) {
            return this.touching_GDGameLayer_GDGameLayer_boolean(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: touching");
    }

    public function touching_GDGameLayer_ArrayList_boolean(layer : GDGameLayer, others : ArrayList<GDGameLayer>, started : Bool) : Bool {
        for (jforeachN89815 in jre.lang.JavaIterable.of(others)) {
            var other : GDGameLayer = jforeachN89815;
            if (this.touching(layer, other, started)) {
                return true;
            }
        }
        return false;
    }

    public function touching_GDGameLayer_GDGameLayer_boolean(layer : GDGameLayer, other : GDGameLayer, started : Bool) : Bool {
        if (!this.bodies.containsKey(layer)) {
            return false;
        }
        final entry : GDPhysicsWorld_Entry = this.bodies.get(layer);
        if (!entry.trackingContacts) {
            entry.trackingContacts = true;
            entry.contacts.sample(entry.body);
        }
        return this.bodies.containsKey(other) && entry.contacts.touching(this.bodies.get(other).body, started);
    }

    // throws Exception
    public function step(state : GDInstructionState, elapsed : haxe.Int64) : Void {
        this.contactQueries.clear();
        final it : Iterator<GDGameLayer> = this.bodies.keySet().iterator();
        while (it.hasNext()) {
            final layer : GDGameLayer = it.next();
            final entry : GDPhysicsWorld_Entry = this.bodies.get(layer);
            if (entry.seen == this.frame && !layer.isDestroyed()) {
                final anyType : GDObject = layer.gdObject;
                final moved : Bool = (entry.x != anyType.X() || entry.y != anyType.Y()) && state.eventForces.speed(layer) > 0;
                if (moved || entry.angle != anyType.Angle()) {
                    final position : Vec2 = (moved ? this.center(anyType) : entry.body.getPosition());
                    entry.body.setTransform(position, ((anyType.Angle()) * Math.PI / 180));
                    entry.body.setAwake(true);
                }
            }
            if (entry.seen != this.frame || layer.isDestroyed()) {
                final joints : Iterator<Joint> = this.joints.values().iterator();
                while (joints.hasNext()) {
                    final joint : Joint = joints.next();
                    if (joint.getBodyB() == entry.body || joint.getBodyA() == entry.body) {
                        this.drives.remove(joint);
                        joints.remove();
                    }
                }
                this.world.destroyBody(entry.body);
                it.remove();
                continue;
            }
            final config : GDPhysicsWorld_Config = entry.config;
            if (jre.lang.JavaString.length(config.activationName) > 0) {
                final active : Bool = state.enabled(layer, config.activationName);
                if (entry.body.isActive() != active) {
                    if (active) {
                        entry.body.setTransform(this.center(layer.gdObject), ((layer.gdObject.Angle()) * Math.PI / 180));
                        entry.body.setAwake(true);
                    }
                    entry.body.setActive(active);
                }
                if (!active) {
                    if (entry.dragId > 0) {
                        this.remove(entry.dragId);
                        entry.dragId = 0;
                    }
                    entry.contacts.begin(entry.body);
                    continue;
                }
            }
            if (entry.trackingContacts) {
                this.contactQueries.add(entry);
            }
            if (!config.draggable) {
                continue;
            }
            if (entry.dragId == 0 && state.touchStarted && state.pointerDown(config.button)) {
                entry.dragPointer = state.physicsPress(layer);
                if (entry.dragPointer != GDInstructionState.NO_PHYSICS_POINTER) {
                    entry.dragId = this.mouse(layer, state.physicsPointer(layer, entry.dragPointer, true, true), state.physicsPointer(layer, entry.dragPointer, true, false), config.force, config.frequency, config.damping);
                }
            }
            if (entry.dragId > 0) {
                if (state.pointerDown(config.button) && state.physicsHeld(entry.dragPointer)) {
                    this.target(entry.dragId, state.physicsPointer(layer, entry.dragPointer, false, true), state.physicsPointer(layer, entry.dragPointer, false, false));
                } else {
                    this.remove(entry.dragId);
                    entry.dragId = 0;
                }
            }
        }
        if (elapsed <= 0) {
            return;
        }
        if (this.rate == 0.0) {
            this.world.clearForces();
            return;
        }
        final seconds : Float = (jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.min(100, elapsed)) *this.rate / 1000.0);
        for (jforeachN93268 in jre.lang.JavaIterable.of(this.contactQueries)) {
            var entry : GDPhysicsWorld_Entry = jforeachN93268;
            entry.contacts.begin(entry.body);
        }
        final steps : Int = jre.lang.JavaMath.min(60, jre.lang.JavaMath.imax(1, jre.lang.JavaMath.d2i(Math.fceil(seconds * 60.0))));
        for (frameIndex in 0...steps) {
            if (!this.drives.isEmpty()) {
                for (jforeachN93527 in jre.lang.JavaIterable.of(this.drives.keySet())) {
                    var joint : Joint = jforeachN93527;
                    this.drives.get(joint).step(joint, seconds / steps);
                }
            }
            if (seconds > 0.0) {
                this.inverseStep = steps / seconds;
            }
            this.pool.step(this.world, seconds / steps, 8, 4);
            for (jforeachN93799 in jre.lang.JavaIterable.of(this.contactQueries)) {
                var entry : GDPhysicsWorld_Entry = jforeachN93799;
                entry.contacts.sample(entry.body);
            }
        }
        this.world.clearForces();
        for (jforeachN93987 in jre.lang.JavaIterable.of(this.bodies.keySet())) {
            var layer : GDGameLayer = jforeachN93987;
            final entry : GDPhysicsWorld_Entry = this.bodies.get(layer);
            if (!entry.body.isActive() || entry.body.getType() == BodyType.STATIC) {
                continue;
            }
            final anyType : GDObject = layer.gdObject;
            final position : Vec2 = entry.body.getPosition();
            entry.x = jre.lang.JavaMath.roundF(jre.lang.JavaNumber.toFloat(position.x) *this.scale - jre.lang.JavaNumber.toFloat(anyType.width) *0.5);
            entry.y = jre.lang.JavaMath.roundF(jre.lang.JavaNumber.toFloat(position.y) *this.scale - jre.lang.JavaNumber.toFloat(anyType.height) *0.5);
            entry.angle = ((((jre.lang.JavaMath.roundD(((entry.body.getAngle()) * 180 / Math.PI) % 360.0)).low) << 16) >> 16);
            layer.setPosition(entry.x, entry.y, layer.getZP());
            if (entry.angle != anyType.Angle()) {
                anyType.setAngle(entry.angle, layer);
            }
            layer.updateGDObject(elapsed);
            entry.angle = anyType.Angle();
        }
        for (jforeachN94866 in jre.lang.JavaIterable.of(this.cameraTargets.keySet())) {
            var camera : String = jforeachN94866;
            final target : GDGameLayer = this.cameraTargets.get(camera);
            if (this.bodies.containsKey(target) && !target.isDestroyed()) {
                final focus : GDObject = target.gdObject;
                final util : GDUtil = GDUtil.getInstance();
                state.centerWorldView(camera, cast (focus.X() + jre.lang.JavaNumber.divide(focus.width, 2) - jre.lang.JavaNumber.divide(util.SceneWindowWidth(), 2)), cast (focus.Y() + jre.lang.JavaNumber.divide(focus.height, 2) - jre.lang.JavaNumber.divide(util.SceneWindowHeight(), 2)));
            }
        }
        this.cameraTargets.clear();
    }

    public function new() {
        this.world = World.withPool(Vec2.of(0, 9.8), this.pool);
        this.fixed = this.world.createBody(new BodyDef());
    }
}

