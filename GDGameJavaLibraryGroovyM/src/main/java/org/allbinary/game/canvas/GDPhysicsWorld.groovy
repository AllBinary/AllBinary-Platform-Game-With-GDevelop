/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.Iterator;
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

/** One Box2D world per active scene. Only layouts with Physics2 request this class. */
@groovy.transform.CompileStatic
public final class GDPhysicsWorld {
    private final GDPhysicsPool pool = new GDPhysicsPool();

    private final World world = World.withPool(Vec2.of(0, 9.8f), this.pool);

    private final Body fixed = this.world.createBody(new BodyDef());

    private final IdentityHashMap<GDGameLayer, Entry> bodies = new IdentityHashMap<GDGameLayer, Entry>();

    private final ArrayList<Entry> contactQueries = new ArrayList<Entry>();

    private final HashMap<Integer, Joint> joints = new HashMap<Integer, Joint>();

    private final HashMap<String, GDGameLayer> cameraTargets = new HashMap<String, GDGameLayer>();

    @groovy.transform.PackageScope void followCamera(final String name, final GDGameLayer layer) {
        this.cameraTargets.put(name, layer);
    }

    private final HashMap<String, Config> templates = new HashMap<String, Config>();

    private int sequence;

    private float scale = 100;

    private double rate = 1;

    @groovy.transform.PackageScope double timeScale() {
        return this.rate;
    }

    @groovy.transform.PackageScope void timeScale(final double rate) {
        if (rate >= 0) {
            this.@rate = rate;
        }
    }

    @groovy.transform.PackageScope void gravity(final double x, final double y) {
        this.world.setGravity(Vec2.of(((float) x), ((float) y)));
        for (final Entry entry : this.bodies.values()) {
            entry.@body.setAwake(true);
        }
    }

    private int frame;

    private static final class Config {
        @groovy.transform.PackageScope String activationName = '';

        @groovy.transform.PackageScope final BodyDef body = new BodyDef();

        @groovy.transform.PackageScope final FixtureDef fixture = new FixtureDef();

        @groovy.transform.PackageScope final HashMap<String, Vec2> anchors = new HashMap<String, Vec2>();

        @groovy.transform.PackageScope boolean circle;

        @groovy.transform.PackageScope double width;

        @groovy.transform.PackageScope double height;

        @groovy.transform.PackageScope double offsetX;

        @groovy.transform.PackageScope double offsetY;

        @groovy.transform.PackageScope boolean draggable;

        @groovy.transform.PackageScope String button = 'Left';

        @groovy.transform.PackageScope double force;

        @groovy.transform.PackageScope double frequency;

        @groovy.transform.PackageScope double damping;

    }

    private static final class Entry {
        @groovy.transform.PackageScope final Body body;

        @groovy.transform.PackageScope final Config config;

        @groovy.transform.PackageScope int x;

        @groovy.transform.PackageScope int y;

        @groovy.transform.PackageScope short angle;

        @groovy.transform.PackageScope int seen;

        @groovy.transform.PackageScope int dragId;

        @groovy.transform.PackageScope int dragPointer = GDInstructionState.NO_PHYSICS_POINTER;

        @groovy.transform.PackageScope boolean trackingContacts;

        @groovy.transform.PackageScope final GDPhysicsContacts contacts = new GDPhysicsContacts();

        Entry(final Body body, final Config config, final GDObject anyType) {
            this.@body = body;
            this.@config = config;
            this.@x = anyType.X();
            this.@y = anyType.Y();
            this.@angle = anyType.Angle();
        }

    }

    @groovy.transform.PackageScope boolean ready() {
        return this.frame > 0;
    }

    // pose with the same resting velocity as freshly created sprite instances.
    @groovy.transform.PackageScope void restorePlacement(final GDGameLayer layer) {
        if (!this.bodies.containsKey(layer)) {
            return;
        }
        final Entry entry = this.bodies.get(layer);
        final GDObject anyType = layer.@gdObject;
        entry.@x = anyType.X();
        entry.@y = anyType.Y();
        entry.@angle = anyType.Angle();
        entry.@body.setTransform(this.center(anyType), ((float) Math.toRadians(entry.@angle)));
        entry.@body.setLinearVelocity(new Vec2());
        entry.@body.setAngularVelocity(0);
        entry.@body.setAwake(true);
    }

    public void begin(final double scale, final double gravityX, final double gravityY) {
        this.cameraTargets.clear();
        if (this.frame == 0) {
            this.@scale = scale > 0 ? ((float) scale) : 100;
            this.world.setGravity(Vec2.of(((float) gravityX), ((float) gravityY)));
            this.world.setAutoClearForces(false);
        }
        this.frame++;
    }

    public void bind(final BasicArrayList layers, final String name, final String bodyType, final String shape, final double width, final double height, final double offsetX, final double offsetY, final double density, final double friction, final double restitution, final double gravityScale, final double linearDamping, final double angularDamping, final boolean fixedRotation, final boolean bullet, final boolean canSleep, final int category, final int mask, final boolean draggable, final String button, final double force, final double frequency, final double damping) throws Exception {
        if (!this.templates.containsKey(name)) {
            final Config config = new Config();
            config.@body.@type = 'Static'.equals(bodyType) ? BodyType.STATIC : 'Kinematic'.equals(bodyType) ? BodyType.KINEMATIC : BodyType.DYNAMIC;
            config.@body.@bullet = bullet;
            config.@body.@fixedRotation = fixedRotation;
            config.@body.@allowSleep = canSleep;
            config.@body.@gravityScale = ((float) gravityScale);
            config.@body.@linearDamping = ((float) linearDamping);
            config.@body.@angularDamping = ((float) angularDamping);
            config.@fixture.@filter.@categoryBits = category;
            config.@fixture.@filter.@maskBits = mask;
            config.@fixture.@density = ((float) Math.max(0, density));
            config.@fixture.@friction = ((float) Math.max(0, friction));
            config.@fixture.@restitution = ((float) Math.max(0, restitution));
            config.@circle = 'Circle'.equals(shape);
            config.@width = width;
            config.@height = height;
            config.@offsetX = offsetX;
            config.@offsetY = offsetY;
            config.@draggable = draggable;
            config.@button = button;
            config.@force = force;
            config.@frequency = frequency;
            config.@damping = damping;
            this.templates.put(name, config);
        }
        for (int i = 0; i < layers.size(); i++) {
            final GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            final Entry entry = this.attach(layer, name);
            final GDObject anyType = layer.@gdObject;
            entry.@seen = this.frame;
            if (entry.@x != anyType.X() || entry.@y != anyType.Y() || entry.@angle != anyType.Angle()) {
                entry.@body.setTransform(this.center(anyType), ((float) Math.toRadians(anyType.Angle())));
                entry.@body.setAwake(true);
            }
        }
    }

    public void configureActivation(final String anyType, final String behavior) {
        this.templates.get(anyType).@activationName = behavior;
    }

    public void anchor(final String anyType, final String point, final double x, final double y) {
        if (this.frame == 1) {
            this.templates.get(anyType).@anchors.put(point, Vec2.of(((float) x), ((float) y)));
        }
    }

    @groovy.transform.PackageScope boolean hasAnchor(final GDGameLayer layer, final String name) {
        return this.bodies.containsKey(layer) && (this.bodies.get(layer).@config.anchors.containsKey(name) || 'Centre'.equalsIgnoreCase(name) || 'Center'.equalsIgnoreCase(name));
    }

    @groovy.transform.PackageScope double anchorValue(final GDGameLayer layer, final String name, final boolean horizontal) {
        final Entry entry = this.bodies.get(layer);
        final GDObject anyType = layer.@gdObject;
        if (!entry.@config.@anchors.containsKey(name)) {
            return horizontal ? anyType.CenterX() : anyType.CenterY();
        }
        final Vec2 point = entry.@config.@anchors.get(name);
        final Vec2 local = this.point(((float) (point.@x * Math.abs(anyType.@scaleX))) - anyType.@width * 0.5d, ((float) (point.@y * Math.abs(anyType.@scaleY))) - anyType.@height * 0.5d);
        final Vec2 worldPoint = entry.@body.getWorldPoint(local);
        return ((float) (this.scale * (horizontal ? worldPoint.@x : worldPoint.@y)));
    }

    private Vec2 point(final double x, final double y) {
        return Vec2.of(((float) (x / this.scale)), ((float) (y / this.scale)));
    }

    private Vec2 center(final GDObject anyType) {
        return this.point(anyType.X() + anyType.@width * 0.5d, anyType.Y() + anyType.@height * 0.5d);
    }

    private Entry attach(final GDGameLayer layer, final String name) {
        if (this.bodies.containsKey(layer)) {
            return this.bodies.get(layer);
        }
        final Config config = this.templates.get(name);
        if (config == null) {
            throw new IllegalStateException('Missing Physics2 definition ' + name);
        }
        final GDObject anyType = layer.@gdObject;
        config.@body.@position.set(this.center(anyType));
        config.@body.@angle = ((float) Math.toRadians(anyType.Angle()));
        final Body body = this.world.createBody(config.@body);
        if (config.@circle) {
            final CircleShape circle = new CircleShape();
            circle.@m_p.set(this.point(config.@offsetX, config.@offsetY));
            final double radius = config.@width > 0 ? config.@width : (anyType.@width + anyType.@height) * 0.25d;
            circle.@m_radius = ((float) (Math.max(0.1d, radius) / this.scale));
            config.@fixture.@shape = circle;
        } else {
            final PolygonShape rectangle = new PolygonShape();
            final double w = config.@width > 0 ? config.@width : anyType.@width;
            final double h = config.@height > 0 ? config.@height : anyType.@height;
            rectangle.setAsOrientedBox(((float) (Math.max(0.1d, w) * 0.5d / this.scale)), ((float) (Math.max(0.1d, h) * 0.5d / this.scale)), this.point(config.@offsetX, config.@offsetY), 0);
            config.@fixture.@shape = rectangle;
        }
        body.createFixture(config.@fixture);
        final Entry entry = new Entry(body, config, anyType);
        entry.@seen = this.frame;
        this.bodies.put(layer, entry);
        return entry;
    }

    // collision filtering, while a bounded impulse follows the requested relative pose.
    private static final class Drive {
        @groovy.transform.PackageScope final Vec2 offset;

        @groovy.transform.PackageScope float angle;

        @groovy.transform.PackageScope float force;

        @groovy.transform.PackageScope float torque;

        @groovy.transform.PackageScope float correction;

        Drive(final GDInstruction data, final float scale) throws Exception {
            this.@offset = Vec2.of(((float) (((float) data.n(3)) / scale)), ((float) (((float) data.n(4)) / scale)));
            this.@angle = ((float) Math.toRadians(data.n(5)));
            this.@force = ((float) Math.max(0, data.n(6)));
            this.@torque = ((float) Math.max(0, data.n(7)));
            this.@correction = data.p(8).length() == 0 ? 0.3f : ((float) Math.max(0, Math.min(1, data.n(8))));
        }

        @groovy.transform.PackageScope void step(final Joint joint, final float dt) {
            final Body a = joint.getBodyA();
            final Body b = joint.getBodyB();
            final Vec2 target = a.getWorldPoint(this.offset);
            final Vec2 error = target.sub(b.getPosition());
            final Vec2 desired = error.mulLocal(((float) (this.correction / dt))).addLocal(a.getLinearVelocityFromWorldPoint(target)).subLocal(b.getLinearVelocity());
            final float speed = desired.normalize();
            final float arm = Vec2.cross(target.sub(a.getWorldCenter()), desired);
            final float inverse = ((float) (((float) (a.@m_invMass + b.@m_invMass)) + ((float) (((float) (arm * arm)) * a.@m_invI))));
            if (inverse > 0 && speed > 0) {
                final Vec2 impulse = desired.mulLocal(Math.min(((float) (this.force * dt)), ((float) (speed / inverse))));
                b.applyLinearImpulse(impulse, b.getWorldCenter());
                a.applyLinearImpulse(impulse.negate(), target);
            }
            final float angularInverse = ((float) (a.@m_invI + b.@m_invI));
            if (angularInverse > 0) {
                final float delta = ((float) (((float) (a.getAngle() + this.angle)) - b.getAngle()));
                final float required = ((float) ((((float) (((float) (((float) (((float) (delta * this.correction)) / dt)) + a.getAngularVelocity())) - b.getAngularVelocity()))) / angularInverse));
                final float impulse = Math.max(((float) (-this.torque * dt)), Math.min(((float) (this.torque * dt)), required));
                b.applyAngularImpulse(impulse);
                a.applyAngularImpulse(-impulse);
            }
        }

    }

    private final IdentityHashMap<Joint, Drive> drives = new IdentityHashMap<Joint, Drive>();

    @groovy.transform.PackageScope int connect(final String type, final GDGameLayer first, final GDGameLayer second, final GDInstruction data) throws Exception {
        if (first === second) {
            return 0;
        }
        final Body a = this.body(first);
        final Body b = this.body(second);
        if (type.equals('Physics2::AddMotorJoint')) {
            final FrictionJointDef link = new FrictionJointDef();
            link.@bodyA = a;
            link.@bodyB = b;
            link.@collideConnected = GDPhysicsJoints.enabled(data.p(9));
            final Drive drive = new Drive(data, this.scale);
            final Joint handle = this.world.createJoint(link);
            this.drives.put(handle, drive);
            return this.add(handle);
        }
        return this.add(this.world.createJoint(GDPhysicsJoints.create(type, a, b, data, this.scale)));
    }

    @groovy.transform.PackageScope int gear(final GDInstruction data) throws Exception {
        final Joint first = this.joints.get(((int) data.n(2)));
        final Joint second = this.joints.get(((int) data.n(3)));
        if (first === second || !(first instanceof RevoluteJoint || first instanceof PrismaticJoint) || !(second instanceof RevoluteJoint || second instanceof PrismaticJoint)) {
            return 0;
        }
        final GearJointDef gear = new GearJointDef();
        gear.@joint1 = first;
        gear.@joint2 = second;
        gear.@bodyA = first.getBodyB();
        gear.@bodyB = second.getBodyB();
        gear.@ratio = data.p(4).length() == 0 ? 1 : ((float) data.n(4));
        gear.@collideConnected = GDPhysicsJoints.enabled(data.p(5));
        return this.add(this.world.createJoint(gear));
    }

    private float inverseStep = 60;

    @groovy.transform.PackageScope boolean sleeping(final GDGameLayer layer) {
        return this.bodies.containsKey(layer) && !this.body(layer).isAwake();
    }

    @groovy.transform.PackageScope boolean firstJointBody(final GDGameLayer layer, final int id) {
        return this.joints.containsKey(id) && this.bodies.containsKey(layer) && this.joints.get(id).getBodyA() === this.body(layer);
    }

    @groovy.transform.PackageScope void changeGravityY(final GDInstruction data) throws Exception {
        this.gravity(this.world.getGravity().@x, data.speedValue(this.world.getGravity().@y, 2));
    }

    @groovy.transform.PackageScope double jointValue(final String property, final int id) {
        final Joint joint = this.joints.get(id);
        if (this.drives.containsKey(joint)) {
            final Drive drive = this.drives.get(joint);
            if ('MotorJointOffsetX'.equals(property)) {
                return ((float) (drive.@offset.@x * this.scale));
            }
            if ('MotorJointOffsetY'.equals(property)) {
                return ((float) (drive.@offset.@y * this.scale));
            }
            if ('MotorJointAngularOffset'.equals(property)) {
                return Math.toDegrees(drive.@angle);
            }
            if ('MotorJointMaxForce'.equals(property)) {
                return drive.@force;
            }
            if ('MotorJointMaxTorque'.equals(property)) {
                return drive.@torque;
            }
            if ('MotorJointCorrectionFactor'.equals(property)) {
                return drive.@correction;
            }
            return 0;
        }
        return GDPhysicsJointSettings.read(this.joints, joint, property, this.scale, this.inverseStep);
    }

    @groovy.transform.PackageScope void adjustJoint(final String type, final GDInstruction data) throws Exception {
        final int id = ((int) data.n(2));
        if (!this.joints.containsKey(id)) {
            return;
        }
        final Joint joint = this.joints.get(id);
        final String property = type.substring('Physics2::'.length());
        joint.getBodyA().setAwake(true);
        joint.getBodyB().setAwake(true);
        if (property.startsWith('Enable')) {
            final boolean enabled = GDPhysicsJoints.enabled(data.p(3));
            if (joint instanceof RevoluteJoint) {
                if (property.equals('EnableRevoluteJointLimits')) {
                    (((RevoluteJoint) joint)).enableLimit(enabled);
                } else if (property.equals('EnableRevoluteJointMotor')) {
                    (((RevoluteJoint) joint)).enableMotor(enabled);
                }
            } else if (joint instanceof PrismaticJoint) {
                if (property.equals('EnablePrismaticJointLimits')) {
                    (((PrismaticJoint) joint)).enableLimit(enabled);
                } else if (property.equals('EnablePrismaticJointMotor')) {
                    (((PrismaticJoint) joint)).enableMotor(enabled);
                }
            } else if (joint instanceof WheelJoint && property.equals('EnableWheelJointMotor')) {
                (((WheelJoint) joint)).enableMotor(enabled);
            }
        } else if (property.equals('RevoluteJointLimits') && joint instanceof RevoluteJoint) {
            final float lower = ((float) Math.toRadians(data.n(3)));
            final float upper = ((float) Math.toRadians(data.n(4)));
            if (lower <= upper) {
                (((RevoluteJoint) joint)).setLimits(lower, upper);
            }
        } else if (property.equals('PrismaticJointLimits') && joint instanceof PrismaticJoint) {
            final float lower = ((float) (((float) data.n(3)) / this.scale));
            final float upper = ((float) (((float) data.n(4)) / this.scale));
            if (lower <= upper) {
                (((PrismaticJoint) joint)).setLimits(lower, upper);
            }
        } else if (this.drives.containsKey(joint)) {
            final Drive drive = this.drives.get(joint);
            if (property.equals('MotorJointOffset')) {
                drive.@offset.setXY(((float) (((float) data.n(3)) / this.scale)), ((float) (((float) data.n(4)) / this.scale)));
            } else {
                final float value = ((float) data.speedValue(this.jointValue(property, id), 3));
                if (property.equals('MotorJointMaxForce') && value >= 0) {
                    drive.@force = value;
                } else if (property.equals('MotorJointMaxTorque') && value >= 0) {
                    drive.@torque = value;
                } else if (property.equals('MotorJointCorrectionFactor') && value >= 0 && value <= 1) {
                    drive.@correction = value;
                } else if (property.equals('MotorJointAngularOffset')) {
                    drive.@angle = ((float) Math.toRadians(value));
                }
            }
        } else {
            GDPhysicsJointSettings.update(joint, property, data.speedValue(this.jointValue(property, id), 3), this.scale);
        }
    }

    private int add(final Joint joint) {
        final int id = ++this.sequence;
        this.joints.put(id, joint);
        joint.getBodyB().setAwake(true);
        return id;
    }

    @groovy.transform.PackageScope int mouse(final GDGameLayer layer, final double x, final double y, final double force, final double frequency, final double damping) {
        final MouseJointDef joint = new MouseJointDef();
        joint.@bodyA = this.fixed;
        joint.@bodyB = this.attach(layer, layer.@gdObject.@name).@body;
        joint.@target.set(this.point(x, y));
        joint.@maxForce = ((float) Math.max(0, force));
        joint.@frequencyHz = frequency > 0 ? ((float) frequency) : 1;
        joint.@dampingRatio = ((float) Math.max(0, damping));
        return this.add(this.world.createJoint(joint));
    }

    @groovy.transform.PackageScope void target(final int id, final double x, final double y) {
        if (this.joints.get(id) instanceof MouseJoint) {
            (((MouseJoint) this.joints.get(id))).setTarget(this.point(x, y));
        }
    }

    @groovy.transform.PackageScope void remove(final int id) {
        if (this.joints.containsKey(id)) {
            final Joint joint = this.joints.remove(id);
            this.drives.remove(joint);
            this.world.destroyJoint(joint);
        }
    }

    @groovy.transform.PackageScope int pivot(final GDGameLayer layer, final double x, final double y, final boolean limit, final double reference, final double lower, final double upper, final boolean motor, final double speed, final double torque) {
        final RevoluteJointDef joint = new RevoluteJointDef();
        joint.initialize(this.fixed, this.attach(layer, layer.@gdObject.@name).@body, this.point(x, y));
        joint.@referenceAngle = ((float) Math.toRadians(reference));
        joint.@enableLimit = limit;
        joint.@lowerAngle = ((float) Math.toRadians(lower));
        joint.@upperAngle = ((float) Math.toRadians(upper));
        joint.@enableMotor = motor;
        joint.@motorSpeed = ((float) Math.toRadians(speed));
        joint.@maxMotorTorque = ((float) torque);
        return this.add(this.world.createJoint(joint));
    }

    @groovy.transform.PackageScope double reactionForce(final int id) {
        if (!this.joints.containsKey(id)) {
            return 0;
        }
        final Vec2 force = new Vec2();
        this.joints.get(id).getReactionForce(60, force);
        return force.length();
    }

    private Body body(final GDGameLayer layer) {
        return this.attach(layer, layer.@gdObject.@name).@body;
    }

    @groovy.transform.PackageScope boolean stationary(final GDGameLayer layer) {
        return this.body(layer).getType() === BodyType.STATIC;
    }

    @groovy.transform.PackageScope void stationaryMode(final GDGameLayer layer) {
        this.body(layer).setType(BodyType.STATIC);
    }

    @groovy.transform.PackageScope void fixedRotation(final GDGameLayer layer, final boolean fixed) {
        final Body body = this.body(layer);
        if (body.isFixedRotation() != fixed) {
            if (fixed) {
                body.setAngularVelocity(0);
            }
            body.setFixedRotation(fixed);
            body.setAwake(true);
        }
    }

    @groovy.transform.PackageScope void resizeCircle(final GDGameLayer layer, final int diameter) {
        final Entry entry = this.bodies.get(layer);
        if (entry == null || !entry.@config.@circle) {
            return;
        }
        final CircleShape circle = new CircleShape();
        circle.@m_p.set(this.point(entry.@config.@offsetX, entry.@config.@offsetY));
        circle.@m_radius = ((float) (Math.max(0.1d, diameter * 0.5d) / this.scale));
        entry.@config.@fixture.@shape = circle;
        entry.@body.destroyFixture(entry.@body.getFixtureList());
        entry.@body.createFixture(entry.@config.@fixture);
        entry.@body.setTransform(this.center(layer.@gdObject), entry.@body.getAngle());
    }

    @groovy.transform.PackageScope double velocity(final GDGameLayer layer, final boolean velocityX) {
        final Vec2 v = this.body(layer).getLinearVelocity();
        return ((float) ((velocityX ? v.@x : v.@y) * this.scale));
    }

    @groovy.transform.PackageScope void velocity(final GDGameLayer layer, final double x, final double y) {
        final Body body = this.body(layer);
        body.setLinearVelocity(this.point(x, y));
        body.setAwake(true);
    }

    @groovy.transform.PackageScope double damping(final GDGameLayer layer) {
        return this.body(layer).getLinearDamping();
    }

    @groovy.transform.PackageScope void damping(final GDGameLayer layer, final double value) {
        this.body(layer).setLinearDamping(((float) Math.max(0, value)));
    }

    @groovy.transform.PackageScope void torque(final GDGameLayer layer, final double value) {
        this.body(layer).applyTorque(((float) value));
    }

    @groovy.transform.PackageScope boolean dragging(final GDGameLayer layer) {
        return this.bodies.containsKey(layer) && this.bodies.get(layer).@dragId > 0;
    }

    @groovy.transform.PackageScope void release(final GDGameLayer layer) {
        if (this.dragging(layer)) {
            final Entry entry = this.bodies.get(layer);
            this.remove(entry.@dragId);
            entry.@dragId = 0;
        }
    }

    @groovy.transform.PackageScope void dragButton(final GDGameLayer layer, final String name) {
        if (this.bodies.containsKey(layer)) {
            this.bodies.get(layer).@config.button = name;
        }
    }

    @groovy.transform.PackageScope void dragSetting(final GDGameLayer layer, final String property, final double value) {
        if (!this.bodies.containsKey(layer)) {
            return;
        }
        final Config config = this.bodies.get(layer).@config;
        if ('SetMaxForce'.equals(property)) {
            config.@force = value;
        }
        if ('SetFrequency'.equals(property)) {
            config.@frequency = value;
        }
        if ('SetDamping'.equals(property)) {
            config.@damping = value;
        }
    }

    @groovy.transform.PackageScope double mass(final GDGameLayer layer) {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(layer.@gdObject.@name)) {
            return 0;
        }
        final Body body = this.body(layer);
        body.setAwake(true);
        return body.getMass();
    }

    @groovy.transform.PackageScope double massCenter(final GDGameLayer layer, final boolean horizontal) {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(layer.@gdObject.@name)) {
            return horizontal ? layer.@gdObject.CenterX() : layer.@gdObject.CenterY();
        }
        final Vec2 center = this.body(layer).getWorldCenter();
        return ((float) ((horizontal ? center.@x : center.@y) * this.scale));
    }

    @groovy.transform.PackageScope void impulseToward(final GDGameLayer layer, final double magnitude, final double x, final double y, final double px, final double py) {
        final Vec2 position = this.body(layer).getPosition();
        final double angle = Math.atan2(y / this.scale - position.@y, x / this.scale - position.@x);
        this.impulseAt(layer, magnitude * Math.cos(angle), magnitude * Math.sin(angle), px, py);
    }

    @groovy.transform.PackageScope void impulseAt(final GDGameLayer layer, final double x, final double y, final double px, final double py) {
        this.body(layer).applyLinearImpulse(Vec2.of(((float) x), ((float) y)), this.point(px, py));
    }

    @groovy.transform.PackageScope void forceAt(final GDGameLayer layer, final double x, final double y, final double px, final double py) {
        this.body(layer).applyForce(Vec2.of(((float) x), ((float) y)), this.point(px, py));
    }

    @groovy.transform.PackageScope void dynamic(final GDGameLayer layer) {
        this.attach(layer, layer.@gdObject.@name).@body.setType(BodyType.DYNAMIC);
    }

    @groovy.transform.PackageScope void force(final GDGameLayer layer, final double strength, final double x, final double y, final double px, final double py) {
        final Body body = this.attach(layer, layer.@gdObject.@name).@body;
        final Vec2 direction = this.point(x, y).sub(body.getPosition());
        if (direction.normalize() > 0) {
            body.applyForce(direction.mulLocal(((float) strength)), this.point(px, py));
        }
    }

    @groovy.transform.PackageScope boolean touching(final GDGameLayer layer, final ArrayList<GDGameLayer> others, final boolean started) {
        for (final GDGameLayer other : others) {
            if (this.touching(layer, other, started)) {
                return true;
            }
        }
        return false;
    }

    @groovy.transform.PackageScope boolean touching(final GDGameLayer layer, final GDGameLayer other, final boolean started) {
        if (!this.bodies.containsKey(layer)) {
            return false;
        }
        final Entry entry = this.bodies.get(layer);
        if (!entry.@trackingContacts) {
            entry.@trackingContacts = true;
            entry.@contacts.sample(entry.@body);
        }
        return this.bodies.containsKey(other) && entry.@contacts.touching(this.bodies.get(other).@body, started);
    }

    public void step(final GDInstructionState state, final long elapsed) throws Exception {
        this.contactQueries.clear();
        final Iterator<GDGameLayer> it = this.bodies.keySet().iterator();
        while (it.hasNext()) {
            final GDGameLayer layer = it.next();
            final Entry entry = this.bodies.get(layer);
            // position so the body writeback does not discard each frame's displacement.
            if (entry.@seen == this.frame && !layer.isDestroyed()) {
                final GDObject anyType = layer.@gdObject;
                final boolean moved = (entry.@x != anyType.X() || entry.@y != anyType.Y()) && state.@eventForces.speed(layer) > 0;
                if (moved || entry.@angle != anyType.Angle()) {
                    final Vec2 position = moved ? this.center(anyType) : entry.@body.getPosition();
                    entry.@body.setTransform(position, ((float) Math.toRadians(anyType.Angle())));
                    entry.@body.setAwake(true);
                }
            }
            if (entry.@seen != this.frame || layer.isDestroyed()) {
                final Iterator<Joint> joints = this.joints.values().iterator();
                while (joints.hasNext()) {
                    final Joint joint = joints.next();
                    if (joint.getBodyB() === entry.@body || joint.getBodyA() === entry.@body) {
                        this.drives.remove(joint);
                        joints.remove();
                    }
                }
                this.world.destroyBody(entry.@body);
                it.remove();
                continue;
            }
            final Config config = entry.@config;
            if (config.@activationName.length() > 0) {
                final boolean active = state.enabled(layer, config.@activationName);
                if (entry.@body.isActive() != active) {
                    if (active) {
                        entry.@body.setTransform(this.center(layer.@gdObject), ((float) Math.toRadians(layer.@gdObject.Angle())));
                        entry.@body.setAwake(true);
                    }
                    entry.@body.setActive(active);
                }
                if (!active) {
                    if (entry.@dragId > 0) {
                        this.remove(entry.@dragId);
                        entry.@dragId = 0;
                    }
                    entry.@contacts.begin(entry.@body);
                    continue;
                }
            }
            if (entry.@trackingContacts) {
                this.contactQueries.add(entry);
            }
            if (!config.@draggable) {
                continue;
            }
            if (entry.@dragId == 0 && state.@touchStarted && state.pointerDown(config.@button)) {
                entry.@dragPointer = state.physicsPress(layer);
                if (entry.@dragPointer != GDInstructionState.NO_PHYSICS_POINTER) {
                    entry.@dragId = this.mouse(layer, state.physicsPointer(layer, entry.@dragPointer, true, true), state.physicsPointer(layer, entry.@dragPointer, true, false), config.@force, config.@frequency, config.@damping);
                }
            }
            if (entry.@dragId > 0) {
                if (state.pointerDown(config.@button) && state.physicsHeld(entry.@dragPointer)) {
                    this.target(entry.@dragId, state.physicsPointer(layer, entry.@dragPointer, false, true), state.physicsPointer(layer, entry.@dragPointer, false, false));
                } else {
                    this.remove(entry.@dragId);
                    entry.@dragId = 0;
                }
            }
        }
        if (elapsed <= 0) {
            return;
        }
        if (this.rate == 0) {
            this.world.clearForces();
            return;
        }
        final float seconds = ((float) (Math.min(100, elapsed) * this.rate / 1000));
        for (final Entry entry : this.contactQueries) {
            entry.@contacts.begin(entry.@body);
        }
        final int steps = Math.min(60, Math.max(1, ((int) Math.ceil(((float) (seconds * 60))))));
        for (int frameIndex = 0; frameIndex < steps; frameIndex++) {
            if (!this.drives.isEmpty()) {
                for (final Joint joint : this.drives.keySet()) {
                    this.drives.get(joint).step(joint, ((float) (seconds / steps)));
                }
            }
            if (seconds > 0) {
                this.@inverseStep = ((float) (steps / seconds));
            }
            this.pool.step(this.world, ((float) (seconds / steps)), 8, 4);
            for (final Entry entry : this.contactQueries) {
                entry.@contacts.sample(entry.@body);
            }
        }
        this.world.clearForces();
        for (final GDGameLayer layer : this.bodies.keySet()) {
            final Entry entry = this.bodies.get(layer);
            if (!entry.@body.isActive() || entry.@body.getType() === BodyType.STATIC) {
                continue;
            }
            final GDObject anyType = layer.@gdObject;
            final Vec2 position = entry.@body.getPosition();
            entry.@x = Math.round(((float) (((float) (position.@x * this.scale)) - ((float) (anyType.@width * 0.5f)))));
            entry.@y = Math.round(((float) (((float) (position.@y * this.scale)) - ((float) (anyType.@height * 0.5f)))));
            entry.@angle = ((short) Math.round(Math.toDegrees(entry.@body.getAngle()) % 360));
            layer.setPosition(entry.@x, entry.@y, layer.getZP());
            if (entry.@angle != anyType.Angle()) {
                anyType.setAngle(entry.@angle, layer);
            }
            layer.updateGDObject(elapsed);
            entry.@angle = anyType.Angle();
        }
        // A camera event sees the pre-step pose. Project the new pose for this frame's draw.
        for (final String camera : this.cameraTargets.keySet()) {
            final GDGameLayer target = this.cameraTargets.get(camera);
            if (this.bodies.containsKey(target) && !target.isDestroyed()) {
                final GDObject focus = target.@gdObject;
                final GDUtil util = GDUtil.getInstance();
                state.centerWorldView(camera, focus.X() + Math.divideExact(focus.@width, 2) - Math.divideExact(util.SceneWindowWidth(), 2), focus.Y() + Math.divideExact(focus.@height, 2) - Math.divideExact(util.SceneWindowHeight(), 2));
            }
        }
        this.cameraTargets.clear();
    }

}


