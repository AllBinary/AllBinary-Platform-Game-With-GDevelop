// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/java/util/IdentityHashMap.dart';
import 'package:allbinary/java/util/Iterator.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layout/GDObject.dart';
import 'package:allbinary/org/allbinary/game/layout/GDUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/jbox2d/collision/shapes/CircleShape.dart';
import 'package:allbinary/org/jbox2d/collision/shapes/PolygonShape.dart';
import 'package:allbinary/org/jbox2d/common/Vec2.dart';
import 'package:allbinary/org/jbox2d/dynamics/Body.dart';
import 'package:allbinary/org/jbox2d/dynamics/BodyDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/BodyType.dart';
import 'package:allbinary/org/jbox2d/dynamics/FixtureDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/World.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/FrictionJointDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/GearJointDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/Joint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/PrismaticJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/RevoluteJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/WheelJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/MouseJoint.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/MouseJointDef.dart';
import 'package:allbinary/org/jbox2d/dynamics/joints/RevoluteJointDef.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPhysicsPool.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstructionState.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPhysicsContacts.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDInstruction.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPhysicsJoints.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDPhysicsJointSettings.dart';

// One Box2D world per active scene. Only layouts with Physics2 request this class. 
class GDPhysicsWorld {
    late GDPhysicsPool pool;
    late World world;
    late Body fixed;
    late IdentityHashMap bodies;
    late ArrayList contactQueries;
    dynamic joints;
    late HashMap cameraTargets;
    late HashMap templates;
    int sequence = 0;
    double scale = 0.0;
    double rate = 0.0;
    int frame = 0;
    late IdentityHashMap drives;
    double inverseStep = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsGDPhysicsWorld() {
    this.pool = GDPhysicsPool();
    this.world = World.withPool(Vec2.of(0.0, 9.800000190734863), this.pool);
    this.fixed = this.world.createBody(BodyDef());
    this.bodies = IdentityHashMap();
    this.contactQueries = ArrayList();
    this.joints = HashMap();
    this.cameraTargets = HashMap();
    this.templates = HashMap();
    this.sequence = 0;
    this.scale = 100.0;
    this.rate = 1.0;
    this.frame = 0;
    this.drives = IdentityHashMap();
    this.inverseStep = 60.0;
    }

    GDPhysicsWorld() {
        this.initFieldsGDPhysicsWorld();
    }
    

    void followCamera(String name, dynamic layer) {
        this.cameraTargets.put(name, layer);
    }
    

    dynamic timeScale([dynamic p0 = jnone]) {
        if (identical(p0, jnone)) {
            return this.timeScale$0();
        }
        if (!identical(p0, jnone) && p0 is double) {
            return this.timeScale$1(p0);
        }
        throw JException('NoSuchMethodError', 'timeScale');
    }

    double timeScale$0() {
        return this.rate;
    }
    

    void timeScale$1(double rate) {
        if (rate >= 0.0) {
            this.rate = rate;
        }
    }
    

    void gravity(double x, double y) {
        this.world.setGravity(Vec2.of(jfloat(x), jfloat(y)));
        for (Entry entry in jiterate<Entry>(this.bodies.values())) {
            entry.body.setAwake(true);
        }
    }
    

    bool ready() {
        return this.frame > 0;
    }
    

    void restorePlacement(GDGameLayer layer) {
        if (!this.bodies.containsKey(layer)) {
            return;
        }
        final Entry entry = this.bodies.get(layer);
        final GDObject anyType = layer.gdObject;
        entry.x = anyType.X();
        entry.y = anyType.Y();
        entry.angle = anyType.Angle_Method();
        entry.body.setTransform(this.center(anyType), jfloat(JMath.toRadians((entry.angle).toDouble())));
        entry.body.setLinearVelocity(Vec2());
        entry.body.setAngularVelocity(0.0);
        entry.body.setAwake(true);
    }
    

    void begin(double scale, double gravityX, double gravityY) {
        this.cameraTargets.clear();
        if (this.frame == 0) {
            this.scale = (scale > 0.0 ? jfloat(scale) : 100.0);
            this.world.setGravity(Vec2.of(jfloat(gravityX), jfloat(gravityY)));
            this.world.setAutoClearForces(false);
        }
        this.frame = jint(this.frame + 1);
    }
    

    void bind(BasicArrayList layers, String name, String bodyType, String shape, double width, double height, double offsetX, double offsetY, double density, double friction, double restitution, double gravityScale, double linearDamping, double angularDamping, bool fixedRotation, bool bullet, bool canSleep, int category, int mask, bool draggable, String button, double force, double frequency, double damping) {
        if (!this.templates.containsKey(name)) {
            final Config config = Config();
            config.body.type = (("Static" == bodyType) ? BodyType.STATIC : (("Kinematic" == bodyType) ? BodyType.KINEMATIC : BodyType.DYNAMIC));
            config.body.bullet = bullet;
            config.body.fixedRotation = fixedRotation;
            config.body.allowSleep = canSleep;
            config.body.gravityScale = jfloat(gravityScale);
            config.body.linearDamping = jfloat(linearDamping);
            config.body.angularDamping = jfloat(angularDamping);
            config.fixture.filter.categoryBits = category;
            config.fixture.filter.maskBits = mask;
            config.fixture.density = jfloat(JMath.maxDouble(0.0, density));
            config.fixture.friction = jfloat(JMath.maxDouble(0.0, friction));
            config.fixture.restitution = jfloat(JMath.maxDouble(0.0, restitution));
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
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = jJavaCast<GDGameLayer>(layers.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            final Entry entry = this.attach(layer, name);
            final GDObject anyType = layer.gdObject;
            entry.seen = this.frame;
            if (entry.x != anyType.X() || entry.y != anyType.Y() || entry.angle != anyType.Angle_Method()) {
                entry.body.setTransform(this.center(anyType), jfloat(JMath.toRadians((anyType.Angle_Method()).toDouble())));
                entry.body.setAwake(true);
            }
        }
    }
    

    void configureActivation(String anyType, String behavior) {
        this.templates.get(anyType).activationName = behavior;
    }
    

    void anchor(String anyType, String point, double x, double y) {
        if (this.frame == 1) {
            this.templates.get(anyType).anchors.put(point, Vec2.of(jfloat(x), jfloat(y)));
        }
    }
    

    bool hasAnchor(dynamic layer, String name) {
        return this.bodies.containsKey(layer) && (this.bodies.get(layer).config.anchors.containsKey(name) || ("Centre".toLowerCase() == name.toLowerCase()) || ("Center".toLowerCase() == name.toLowerCase()));
    }
    

    double anchorValue(GDGameLayer layer, String name, bool horizontal) {
        final Entry entry = this.bodies.get(layer);
        final GDObject anyType = layer.gdObject;
        if (!entry.config.anchors.containsKey(name)) {
            return ((horizontal ? anyType.CenterX() : anyType.CenterY())).toDouble();
        }
        final Vec2 point = entry.config.anchors.get(name);
        final Vec2 local = this.point(jfloat(point.x * (anyType.scaleX).abs()) - (anyType.width).toDouble() * 0.5, jfloat(point.y * (anyType.scaleY).abs()) - (anyType.height).toDouble() * 0.5);
        final Vec2 worldPoint = entry.body.getWorldPoint(local);
        return jfloat(this.scale * ((horizontal ? worldPoint.x : worldPoint.y)));
    }
    

    Vec2 point(double x, double y) {
        return Vec2.of(jfloat((x / this.scale)), jfloat((y / this.scale)));
    }
    

    Vec2 center(GDObject anyType) {
        return this.point((anyType.X()).toDouble() + (anyType.width).toDouble() * 0.5, (anyType.Y()).toDouble() + (anyType.height).toDouble() * 0.5);
    }
    

    Entry attach(dynamic layer, String name) {
        if (this.bodies.containsKey(layer)) {
            return this.bodies.get(layer);
        }
        final dynamic config = this.templates.get(name);
        if (config == null) {
            throw JException('IllegalStateException', "Missing Physics2 definition " + jstr(name));
        }
        final GDObject anyType = layer.gdObject;
        config.body.position.set(this.center(anyType));
        config.body.angle = jfloat(JMath.toRadians((anyType.Angle_Method()).toDouble()));
        final Body body = this.world.createBody(config.body);
        if (config.circle) {
            final CircleShape circle = CircleShape();
            circle.m_p.set(this.point(config.offsetX, config.offsetY));
            final double radius = (config.width > 0.0 ? config.width : (jint((anyType.width + (anyType.height as int)))).toDouble() * 0.25);
            circle.m_radius = jfloat((JMath.maxDouble(0.1, radius) / this.scale));
            config.fixture.shape = circle;
        } else {
            final PolygonShape rectangle = PolygonShape();
            final double w = (config.width > 0.0 ? config.width : (anyType.width).toDouble());
            final double h = (config.height > 0.0 ? config.height : (anyType.height).toDouble());
            rectangle.setAsOrientedBox(jfloat((JMath.maxDouble(0.1, w) * 0.5 / this.scale)), jfloat((JMath.maxDouble(0.1, h) * 0.5 / this.scale)), this.point(config.offsetX, config.offsetY), 0.0);
            config.fixture.shape = rectangle;
        }
        body.createFixture(config.fixture);
        final Entry entry = Entry(body, config, anyType);
        entry.seen = this.frame;
        this.bodies.put(layer, entry);
        return entry;
    }
    

    int connect(String type, dynamic first, dynamic second, GDInstruction data) {
        if (identical(first, second)) {
            return 0;
        }
        final Body a = this.body(first);
        final Body b = this.body(second);
        if ((type == "Physics2::AddMotorJoint")) {
            final FrictionJointDef link = FrictionJointDef();
            link.bodyA = a;
            link.bodyB = b;
            link.collideConnected = GDPhysicsJoints.enabled(data.p(9));
            final Drive drive = Drive(data, this.scale);
            final Joint handle = this.world.createJoint(link);
            this.drives.put(handle, drive);
            return this.add(handle);
        }
        return this.add(this.world.createJoint(GDPhysicsJoints.create(type, a, b, data, this.scale)));
    }
    

    int gear(GDInstruction data) {
        final Joint first = this.joints.get(JMath.toInt32(data.n(2)));
        final Joint second = this.joints.get(JMath.toInt32(data.n(3)));
        if (identical(first, second) || !((first is RevoluteJoint) || (first is PrismaticJoint)) || !((second is RevoluteJoint) || (second is PrismaticJoint))) {
            return 0;
        }
        final GearJointDef gear = GearJointDef();
        gear.joint1 = first;
        gear.joint2 = second;
        gear.bodyA = first.getBodyB();
        gear.bodyB = second.getBodyB();
        gear.ratio = (data.p(4).length == 0 ? 1.0 : jfloat(data.n(4)));
        gear.collideConnected = GDPhysicsJoints.enabled(data.p(5));
        return this.add(this.world.createJoint(gear));
    }
    

    bool sleeping(GDGameLayer layer) {
        return this.bodies.containsKey(layer) && !this.body(layer).isAwake();
    }
    

    bool firstJointBody(GDGameLayer layer, int id) {
        return this.joints.containsKey(id) && this.bodies.containsKey(layer) && identical(this.joints.get(id).getBodyA(), this.body(layer));
    }
    

    void changeGravityY(GDInstruction data) {
        this.gravity(this.world.getGravity().x, data.speedValue(this.world.getGravity().y, 2));
    }
    

    double jointValue(String property, int id) {
        final Joint joint = this.joints.get(id);
        if (this.drives.containsKey(joint)) {
            final Drive drive = this.drives.get(joint);
            if (("MotorJointOffsetX" == property)) {
                return jfloat(drive.offset.x * this.scale);
            }
            if (("MotorJointOffsetY" == property)) {
                return jfloat(drive.offset.y * this.scale);
            }
            if (("MotorJointAngularOffset" == property)) {
                return JMath.toDegrees(drive.angle);
            }
            if (("MotorJointMaxForce" == property)) {
                return drive.force;
            }
            if (("MotorJointMaxTorque" == property)) {
                return drive.torque;
            }
            if (("MotorJointCorrectionFactor" == property)) {
                return drive.correction;
            }
            return 0.0;
        }
        return GDPhysicsJointSettings.read(this.joints, joint, property, this.scale, this.inverseStep);
    }
    

    void adjustJoint(String type, GDInstruction data) {
        final int id = JMath.toInt32(data.n(2));
        if (!this.joints.containsKey(id)) {
            return;
        }
        final Joint joint = this.joints.get(id);
        final String property = type.substring("Physics2::".length);
        joint.getBodyA().setAwake(true);
        joint.getBodyB().setAwake(true);
        if (property.startsWith("Enable")) {
            final bool enabled = GDPhysicsJoints.enabled(data.p(3));
            if ((joint is RevoluteJoint)) {
                if ((property == "EnableRevoluteJointLimits")) {
                    ((joint as RevoluteJoint)).enableLimit(enabled);
                } else if ((property == "EnableRevoluteJointMotor")) {
                    ((joint as RevoluteJoint)).enableMotor(enabled);
                }
            } else if ((joint is PrismaticJoint)) {
                if ((property == "EnablePrismaticJointLimits")) {
                    ((joint as PrismaticJoint)).enableLimit(enabled);
                } else if ((property == "EnablePrismaticJointMotor")) {
                    ((joint as PrismaticJoint)).enableMotor(enabled);
                }
            } else if ((joint is WheelJoint) && (property == "EnableWheelJointMotor")) {
                (joint).enableMotor(enabled);
            }
        } else if ((property == "RevoluteJointLimits") && (joint is RevoluteJoint)) {
            final double lower = jfloat(JMath.toRadians(data.n(3)));
            final double upper = jfloat(JMath.toRadians(data.n(4)));
            if (lower <= upper) {
                ((joint as RevoluteJoint)).setLimits(lower, upper);
            }
        } else if ((property == "PrismaticJointLimits") && (joint is PrismaticJoint)) {
            final double lower = jfloat(jfloat(data.n(3)) / this.scale);
            final double upper = jfloat(jfloat(data.n(4)) / this.scale);
            if (lower <= upper) {
                ((joint as PrismaticJoint)).setLimits(lower, upper);
            }
        } else if (this.drives.containsKey(joint)) {
            final Drive drive = this.drives.get(joint);
            if ((property == "MotorJointOffset")) {
                drive.offset.setXY(jfloat(jfloat(data.n(3)) / this.scale), jfloat(jfloat(data.n(4)) / this.scale));
            } else {
                final double value = jfloat(data.speedValue(this.jointValue(property, id), 3));
                if ((property == "MotorJointMaxForce") && value >= 0.0) {
                    drive.force = value;
                } else if ((property == "MotorJointMaxTorque") && value >= 0.0) {
                    drive.torque = value;
                } else if ((property == "MotorJointCorrectionFactor") && value >= 0.0 && value <= 1.0) {
                    drive.correction = value;
                } else if ((property == "MotorJointAngularOffset")) {
                    drive.angle = jfloat(JMath.toRadians(value));
                }
            }
        } else {
            GDPhysicsJointSettings.update(joint, property, data.speedValue(this.jointValue(property, id), 3), this.scale);
        }
    }
    

    int add(dynamic joint) {
        final int id = (this.sequence = jint(this.sequence + 1));
        this.joints.put(id, joint);
        joint.getBodyB().setAwake(true);
        return id;
    }
    

    int mouse(dynamic layer, double x, double y, double force, double frequency, double damping) {
        final MouseJointDef joint = MouseJointDef();
        joint.bodyA = this.fixed;
        joint.bodyB = this.attach(layer, layer.gdObject.name).body;
        joint.target.set(this.point(x, y));
        joint.maxForce = jfloat(JMath.maxDouble(0.0, force));
        joint.frequencyHz = (frequency > 0.0 ? jfloat(frequency) : 1.0);
        joint.dampingRatio = jfloat(JMath.maxDouble(0.0, damping));
        return this.add(this.world.createJoint(joint));
    }
    

    void target(int id, double x, double y) {
        if ((this.joints.get(id) is MouseJoint)) {
            (jJavaCast<MouseJoint>(this.joints.get(id))).setTarget(this.point(x, y));
        }
    }
    

    void remove(int id) {
        if (this.joints.containsKey(id)) {
            final Joint joint = this.joints.remove(id);
            this.drives.remove(joint);
            this.world.destroyJoint(joint);
        }
    }
    

    int pivot(dynamic layer, double x, double y, bool limit, double reference, double lower, double upper, bool motor, double speed, double torque) {
        final RevoluteJointDef joint = RevoluteJointDef();
        joint.initialize(this.fixed, this.attach(layer, layer.gdObject.name).body, this.point(x, y));
        joint.referenceAngle = jfloat(JMath.toRadians(reference));
        joint.enableLimit = limit;
        joint.lowerAngle = jfloat(JMath.toRadians(lower));
        joint.upperAngle = jfloat(JMath.toRadians(upper));
        joint.enableMotor = motor;
        joint.motorSpeed = jfloat(JMath.toRadians(speed));
        joint.maxMotorTorque = jfloat(torque);
        return this.add(this.world.createJoint(joint));
    }
    

    double reactionForce(int id) {
        if (!this.joints.containsKey(id)) {
            return 0.0;
        }
        final Vec2 force = Vec2();
        this.joints.get(id).getReactionForce(60.0, force);
        return force.length();
    }
    

    Body body(dynamic layer) {
        return this.attach(layer, layer.gdObject.name).body;
    }
    

    bool stationary(GDGameLayer layer) {
        return identical(this.body(layer).getType(), BodyType.STATIC);
    }
    

    void stationaryMode(dynamic layer) {
        this.body(layer).setType(BodyType.STATIC);
    }
    

    void fixedRotation(dynamic layer, bool fixed) {
        final Body body = this.body(layer);
        if (body.isFixedRotation() != fixed) {
            if (fixed) {
                body.setAngularVelocity(0.0);
            }
            body.setFixedRotation(fixed);
            body.setAwake(true);
        }
    }
    

    void resizeCircle(GDGameLayer layer, int diameter) {
        final dynamic entry = this.bodies.get(layer);
        if (entry == null || !entry.config.circle) {
            return;
        }
        final CircleShape circle = CircleShape();
        circle.m_p.set(this.point(entry.config.offsetX, entry.config.offsetY));
        circle.m_radius = jfloat((JMath.maxDouble(0.1, (diameter).toDouble() * 0.5) / this.scale));
        entry.config.fixture.shape = circle;
        entry.body.destroyFixture(entry.body.getFixtureList());
        entry.body.createFixture(entry.config.fixture);
        entry.body.setTransform(this.center(layer.gdObject), entry.body.getAngle());
    }
    

    dynamic velocity([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone]) {
        if (!identical(p1, jnone) && identical(p2, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && p1 is bool) {
            return this.velocity$2(p0, p1);
        }
        if (!identical(p2, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && p1 is double && p2 is double) {
            return this.velocity$3(p0, p1, p2);
        }
        throw JException('NoSuchMethodError', 'velocity');
    }

    double velocity$2(dynamic layer, bool velocityX) {
        final Vec2 v = this.body(layer).getLinearVelocity();
        return jfloat(((velocityX ? v.x : v.y)) * this.scale);
    }
    

    void velocity$3(dynamic layer, double x, double y) {
        final Body body = this.body(layer);
        body.setLinearVelocity(this.point(x, y));
        body.setAwake(true);
    }
    

    dynamic damping([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p0, jnone) && identical(p1, jnone) && jMatchesJavaReference<GDGameLayer>(p0)) {
            return this.damping$1(p0);
        }
        if (!identical(p1, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && p1 is double) {
            return this.damping$2(p0, p1);
        }
        throw JException('NoSuchMethodError', 'damping');
    }

    double damping$1(dynamic layer) {
        return this.body(layer).getLinearDamping();
    }
    

    void damping$2(dynamic layer, double value) {
        this.body(layer).setLinearDamping(jfloat(JMath.maxDouble(0.0, value)));
    }
    

    void torque(dynamic layer, double value) {
        this.body(layer).applyTorque(jfloat(value));
    }
    

    bool dragging(dynamic layer) {
        return this.bodies.containsKey(layer) && this.bodies.get(layer).dragId > 0;
    }
    

    void release(dynamic layer) {
        if (this.dragging(layer)) {
            final Entry entry = this.bodies.get(layer);
            this.remove(entry.dragId);
            entry.dragId = 0;
        }
    }
    

    void dragButton(dynamic layer, dynamic name) {
        if (this.bodies.containsKey(layer)) {
            this.bodies.get(layer).config.button = name;
        }
    }
    

    void dragSetting(dynamic layer, String property, double value) {
        if (!this.bodies.containsKey(layer)) {
            return;
        }
        final Config config = this.bodies.get(layer).config;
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
    

    double mass(GDGameLayer layer) {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(layer.gdObject.name)) {
            return 0.0;
        }
        final Body body = this.body(layer);
        body.setAwake(true);
        return body.getMass();
    }
    

    double massCenter(GDGameLayer layer, bool horizontal) {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(layer.gdObject.name)) {
            return ((horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY())).toDouble();
        }
        final Vec2 center = this.body(layer).getWorldCenter();
        return jfloat(((horizontal ? center.x : center.y)) * this.scale);
    }
    

    void impulseToward(dynamic layer, double magnitude, double x, double y, double px, double py) {
        final Vec2 position = this.body(layer).getPosition();
        final double angle = JMath.atan2(y / this.scale - position.y, x / this.scale - position.x);
        this.impulseAt(layer, magnitude * JMath.cos(angle), magnitude * JMath.sin(angle), px, py);
    }
    

    void impulseAt(dynamic layer, double x, double y, double px, double py) {
        this.body(layer).applyLinearImpulse(Vec2.of(jfloat(x), jfloat(y)), this.point(px, py));
    }
    

    void forceAt(dynamic layer, double x, double y, double px, double py) {
        this.body(layer).applyForce(Vec2.of(jfloat(x), jfloat(y)), this.point(px, py));
    }
    

    void dynamic$(dynamic layer) {
        this.attach(layer, layer.gdObject.name).body.setType(BodyType.DYNAMIC);
    }
    

    void force(dynamic layer, double strength, double x, double y, double px, double py) {
        final Body body = this.attach(layer, layer.gdObject.name).body;
        final Vec2 direction = this.point(x, y).sub(body.getPosition());
        if (direction.normalize() > 0.0) {
            body.applyForce(direction.mulLocal(jfloat(strength)), this.point(px, py));
        }
    }
    

    bool touching([dynamic p0 = jnone, dynamic p1 = jnone, dynamic p2 = jnone]) {
        if (!identical(p2, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && jMatchesJavaReference<ArrayList>(p1) && p2 is bool) {
            return this.touching$3$GDGameLayer_ArrayList_B(p0, p1, p2);
        }
        if (!identical(p2, jnone) && jMatchesJavaReference<GDGameLayer>(p0) && jMatchesJavaReference<GDGameLayer>(p1) && p2 is bool) {
            return this.touching$3$GDGameLayer_GDGameLayer_B(p0, p1, p2);
        }
        throw JException('NoSuchMethodError', 'touching');
    }

    bool touching$3$GDGameLayer_ArrayList_B(GDGameLayer layer, ArrayList others, bool started) {
        for (GDGameLayer other in jiterate<GDGameLayer>(others)) {
            if (this.touching(layer, other, started)) {
                return true;
            }
        }
        return false;
    }
    

    bool touching$3$GDGameLayer_GDGameLayer_B(GDGameLayer layer, GDGameLayer other, bool started) {
        if (!this.bodies.containsKey(layer)) {
            return false;
        }
        final Entry entry = this.bodies.get(layer);
        if (!entry.trackingContacts) {
            entry.trackingContacts = true;
            entry.contacts.sample(entry.body);
        }
        return this.bodies.containsKey(other) && entry.contacts.touching(this.bodies.get(other).body, started);
    }
    

    void step(GDInstructionState state, int elapsed) {
        this.contactQueries.clear();
        final Iterator it = this.bodies.keySet().iterator();
        while (it.hasNext()) {
            final GDGameLayer layer = it.next();
            final Entry entry = this.bodies.get(layer);
            if (entry.seen == this.frame && !layer.isDestroyed()) {
                final GDObject anyType = layer.gdObject;
                final bool moved = (entry.x != anyType.X() || entry.y != anyType.Y()) && state.eventForces.speed(layer) > 0.0;
                if (moved || entry.angle != anyType.Angle_Method()) {
                    final Vec2 position = (moved ? this.center(anyType) : entry.body.getPosition());
                    entry.body.setTransform(position, jfloat(JMath.toRadians((anyType.Angle_Method()).toDouble())));
                    entry.body.setAwake(true);
                }
            }
            if (entry.seen != this.frame || layer.isDestroyed()) {
                final Iterator joints = this.joints.values().iterator();
                while (joints.hasNext()) {
                    final Joint joint = joints.next();
                    if (identical(joint.getBodyB(), entry.body) || identical(joint.getBodyA(), entry.body)) {
                        this.drives.remove(joint);
                        joints.remove();
                    }
                }
                this.world.destroyBody(entry.body);
                it.remove();
                continue;
            }
            final Config config = entry.config;
            if (config.activationName.length > 0) {
                final bool active = state.enabled(layer, config.activationName);
                if (entry.body.isActive() != active) {
                    if (active) {
                        entry.body.setTransform(this.center(layer.gdObject), jfloat(JMath.toRadians((layer.gdObject.Angle_Method()).toDouble())));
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
        final double seconds = jfloat((((100 < elapsed ? 100 : elapsed)).toDouble() * this.rate / 1000.0));
        for (Entry entry in jiterate<Entry>(this.contactQueries)) {
            entry.contacts.begin(entry.body);
        }
        final int steps = JMath.minInt(60, JMath.maxInt(1, JMath.toInt32(JMath.ceil(jfloat(seconds * 60.0)))));
        for (int frameIndex = 0; frameIndex < steps; frameIndex++) {
            if (!this.drives.isEmpty()) {
                for (Joint joint in jiterate<Joint>(this.drives.keySet())) {
                    this.drives.get(joint).step(joint, jfloat(seconds / (steps).toDouble()));
                }
            }
            if (seconds > 0.0) {
                this.inverseStep = jfloat((steps).toDouble() / seconds);
            }
            this.pool.step(this.world, jfloat(seconds / (steps).toDouble()), 8, 4);
            for (Entry entry in jiterate<Entry>(this.contactQueries)) {
                entry.contacts.sample(entry.body);
            }
        }
        this.world.clearForces();
        for (GDGameLayer layer in jiterate<GDGameLayer>(this.bodies.keySet())) {
            final Entry entry = this.bodies.get(layer);
            if (!entry.body.isActive() || identical(entry.body.getType(), BodyType.STATIC)) {
                continue;
            }
            final GDObject anyType = layer.gdObject;
            final Vec2 position = entry.body.getPosition();
            entry.x = jsaturate(JMath.round(jfloat(jfloat(position.x * this.scale) - jfloat((anyType.width).toDouble()) * 0.5)));
            entry.y = jsaturate(JMath.round(jfloat(jfloat(position.y * this.scale) - jfloat((anyType.height).toDouble()) * 0.5)));
            entry.angle = jshort(JMath.round((JMath.toDegrees(entry.body.getAngle())).remainder(360.0)));
            layer.setPosition(entry.x, entry.y, layer.getZP());
            if (entry.angle != anyType.Angle_Method()) {
                anyType.setAngle(entry.angle, layer);
            }
            layer.updateGDObject(elapsed);
            entry.angle = anyType.Angle_Method();
        }
        for (String camera in jiterate<String>(this.cameraTargets.keySet())) {
            final GDGameLayer target = this.cameraTargets.get(camera);
            if (this.bodies.containsKey(target) && !target.isDestroyed()) {
                final GDObject focus = target.gdObject;
                final GDUtil util = GDUtil.getInstance();
                state.centerWorldView(camera, jint(focus.X() + (focus.width ~/ 2 as int) - (util.SceneWindowWidth() ~/ 2 as int)), jint(focus.Y() + (focus.height ~/ 2 as int) - (util.SceneWindowHeight() ~/ 2 as int)));
            }
        }
        this.cameraTargets.clear();
    }
}

class Config {
    late String activationName;
    dynamic body;
    dynamic fixture;
    late HashMap anchors;
    bool circle = false;
    double width = 0.0;
    double height = 0.0;
    double offsetX = 0.0;
    double offsetY = 0.0;
    bool draggable = false;
    late String button;
    double force = 0.0;
    double frequency = 0.0;
    double damping = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsConfig() {
        this.activationName = "";
        this.body = BodyDef();
        this.fixture = FixtureDef();
        this.anchors = HashMap();
        this.circle = false;
        this.width = 0.0;
        this.height = 0.0;
        this.offsetX = 0.0;
        this.offsetY = 0.0;
        this.draggable = false;
        this.button = "Left";
        
        this.frequency = 0.0;
        this.damping = 0.0;
    }

    Config() {
        this.initFieldsConfig();
    }
}

class Entry {
    dynamic body;
    late Config config;
    int x = 0;
    int y = 0;
    int angle = 0;
    int seen = 0;
    int dragId = 0;
    int dragPointer = 0;
    bool trackingContacts = false;
    late GDPhysicsContacts contacts;

    // Java field initializers run after the base constructor
    void initFieldsEntry() {
        
        
        
        
        
        this.seen = 0;
        this.dragId = 0;
        this.dragPointer = GDInstructionState.NO_PHYSICS_POINTER;
        this.trackingContacts = false;
        this.contacts = GDPhysicsContacts();
    }
        

        Entry(Body body, Config config, GDObject anyType) {
            this.initFieldsEntry();
            this.body = body;
            this.config = config;
            this.x = anyType.X();
            this.y = anyType.Y();
            this.angle = anyType.Angle_Method();
        }
}

// collision filtering, while a bounded impulse follows the requested relative pose.
class Drive {
    late Vec2 offset;
    double angle = 0.0;
    double force = 0.0;
    double torque = 0.0;
    double correction = 0.0;

    // Java field initializers run after the base constructor
    void initFieldsDrive() {
        
        
        
        
        
    }
        

        Drive(GDInstruction data, double scale) {
            this.initFieldsDrive();
            this.offset = Vec2.of(jfloat(jfloat(data.n(3)) / scale), jfloat(jfloat(data.n(4)) / scale));
            this.angle = jfloat(JMath.toRadians(data.n(5)));
            this.force = jfloat(JMath.maxDouble(0.0, data.n(6)));
            this.torque = jfloat(JMath.maxDouble(0.0, data.n(7)));
            this.correction = (data.p(8).length == 0 ? 0.30000001192092896 : jfloat(JMath.maxDouble(0.0, JMath.minDouble(1.0, data.n(8)))));
        }
        

        void step(Joint joint, double dt) {
            final Body a = joint.getBodyA();
            final Body b = joint.getBodyB();
            final Vec2 target = a.getWorldPoint(this.offset);
            final Vec2 error = target.sub(b.getPosition());
            final Vec2 desired = error.mulLocal(jfloat(this.correction / dt)).addLocal(a.getLinearVelocityFromWorldPoint(target)).subLocal(b.getLinearVelocity());
            final double speed = desired.normalize();
            final double arm = Vec2.cross(target.sub(a.getWorldCenter()), desired);
            final double inverse = jfloat(jfloat(a.m_invMass + b.m_invMass) + jfloat(jfloat(arm * arm) * a.m_invI));
            if (inverse > 0.0 && speed > 0.0) {
                final Vec2 impulse = desired.mulLocal(JMath.minDouble(jfloat(this.force * dt), jfloat(speed / inverse)));
                b.applyLinearImpulse(impulse, b.getWorldCenter());
                a.applyLinearImpulse(impulse.negate(), target);
            }
            final double angularInverse = jfloat(a.m_invI + b.m_invI);
            if (angularInverse > 0.0) {
                final double delta = jfloat(jfloat(a.getAngle() + this.angle) - b.getAngle());
                final double required$ = jfloat((jfloat(jfloat(jfloat(jfloat(delta * this.correction) / dt) + a.getAngularVelocity()) - b.getAngularVelocity())) / angularInverse);
                final double impulse = JMath.maxDouble(jfloat(-this.torque * dt), JMath.minDouble(jfloat(this.torque * dt), required$));
                b.applyAngularImpulse(impulse);
                a.applyAngularImpulse(-impulse);
            }
        }
}

