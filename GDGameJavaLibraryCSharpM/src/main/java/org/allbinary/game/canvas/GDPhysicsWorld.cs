// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using GDGameLayer = org.allbinary.game.layer.GDGameLayer;
using GDObject = org.allbinary.game.layout.GDObject;
using GDUtil = org.allbinary.game.layout.GDUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using CircleShape = org.jbox2d.collision.shapes.CircleShape;
using PolygonShape = org.jbox2d.collision.shapes.PolygonShape;
using Vec2 = org.jbox2d.common.Vec2;
using Body = org.jbox2d.dynamics.Body;
using BodyDef = org.jbox2d.dynamics.BodyDef;
using BodyType = org.jbox2d.dynamics.BodyType;
using FixtureDef = org.jbox2d.dynamics.FixtureDef;
using World = org.jbox2d.dynamics.World;
using FrictionJointDef = org.jbox2d.dynamics.joints.FrictionJointDef;
using GearJointDef = org.jbox2d.dynamics.joints.GearJointDef;
using Joint = org.jbox2d.dynamics.joints.Joint;
using PrismaticJoint = org.jbox2d.dynamics.joints.PrismaticJoint;
using RevoluteJoint = org.jbox2d.dynamics.joints.RevoluteJoint;
using WheelJoint = org.jbox2d.dynamics.joints.WheelJoint;
using MouseJoint = org.jbox2d.dynamics.joints.MouseJoint;
using MouseJointDef = org.jbox2d.dynamics.joints.MouseJointDef;
using RevoluteJointDef = org.jbox2d.dynamics.joints.RevoluteJointDef;

namespace org.allbinary.game.canvas;

// One Box2D world per active scene. Only layouts with Physics2 request this class. 
public class GDPhysicsWorld
{
    private readonly GDPhysicsPool pool = new GDPhysicsPool();
    private readonly World world;
    private readonly Body @fixed;
    private readonly IdentityHashMap<GDGameLayer, Entry> bodies = new IdentityHashMap<GDGameLayer, Entry>();
    private readonly ArrayList<Entry> contactQueries = new ArrayList<Entry>();
    private readonly HashMap<int?, Joint> joints = new HashMap<int?, Joint>();
    private readonly HashMap<string, GDGameLayer> cameraTargets = new HashMap<string, GDGameLayer>();
    public virtual void followCamera(string name, GDGameLayer layer)
    {
        this.cameraTargets.put(name, layer);
    }

    private readonly HashMap<string, Config> templates = new HashMap<string, Config>();
    private int sequence = 0;
    private float scale = 100f;
    private double rate = 1.0;
    public virtual double timeScale()
    {
        return this.rate;
    }

    public virtual void timeScale(double rate)
    {
        if (rate >= 0.0) {
            this.rate = rate;
        }
    }

    public virtual void gravity(double x, double y)
    {
        this.world.setGravity(Vec2.of(((float) x), ((float) y)));
        foreach (Entry entry in this.bodies.values()) {
            entry.body.setAwake(true);
        }
    }

    private int frame = 0;
    public class Config
    {
        public string activationName = "";
        public readonly BodyDef body = new BodyDef();
        public readonly FixtureDef fixture = new FixtureDef();
        public readonly HashMap<string, Vec2> anchors = new HashMap<string, Vec2>();
        public bool circle = false;
        public double width = 0.0;
        public double height = 0.0;
        public double offsetX = 0.0;
        public double offsetY = 0.0;
        public bool draggable = false;
        public string button = "Left";
        public double force;
        public double frequency = 0.0;
        public double damping = 0.0;
    }
    public class Entry
    {
        public readonly Body body;
        public readonly Config config;
        public int x;
        public int y;
        public short angle;
        public int seen = 0;
        public int dragId = 0;
        public int dragPointer = GDInstructionState.NO_PHYSICS_POINTER;
        public bool trackingContacts = false;
        public readonly GDPhysicsContacts contacts = new GDPhysicsContacts();
        public Entry(Body body, Config config, GDObject anyType)
        {
            this.body = body;
            this.config = config;
            this.x = anyType.X();
            this.y = anyType.Y();
            this.angle = anyType.Angle();
        }

    }
    public virtual bool ready()
    {
        return this.frame > 0;
    }

    public virtual void restorePlacement(GDGameLayer layer)
    {
        if (!this.bodies.containsKey(layer)) {
            return;
        }
        Entry entry = this.bodies.get(layer);
        GDObject anyType = layer.gdObject;
        entry.x = anyType.X();
        entry.y = anyType.Y();
        entry.angle = anyType.Angle();
        entry.body.setTransform(this.center(anyType), ((float) ((entry.angle) * 0.017453292519943295)));
        entry.body.setLinearVelocity(new Vec2());
        entry.body.setAngularVelocity(0);
        entry.body.setAwake(true);
    }

    public virtual void begin(double scale, double gravityX, double gravityY)
    {
        this.cameraTargets.clear();
        if (this.frame == 0) {
            this.scale = (scale > 0.0 ? ((float) scale) : 100);
            this.world.setGravity(Vec2.of(((float) gravityX), ((float) gravityY)));
            this.world.setAutoClearForces(false);
        }
        this.frame++;
    }

    // throws Exception
    public virtual void bind(BasicArrayList layers, string name, string bodyType, string shape, double width, double height, double offsetX, double offsetY, double density, double friction, double restitution, double gravityScale, double linearDamping, double angularDamping, bool fixedRotation, bool bullet, bool canSleep, int category, int mask, bool draggable, string button, double force, double frequency, double damping)
    {
        if (!this.templates.containsKey(name)) {
            Config config = new Config();
            config.body.type = ("Static".Equals(bodyType) ? BodyType.STATIC : ("Kinematic".Equals(bodyType) ? BodyType.KINEMATIC : BodyType.DYNAMIC));
            config.body.bullet = bullet;
            config.body.fixedRotation = fixedRotation;
            config.body.allowSleep = canSleep;
            config.body.gravityScale = ((float) gravityScale);
            config.body.linearDamping = ((float) linearDamping);
            config.body.angularDamping = ((float) angularDamping);
            config.fixture.filter.categoryBits = category;
            config.fixture.filter.maskBits = mask;
            config.fixture.density = ((float) Math.Max(0, density));
            config.fixture.friction = ((float) Math.Max(0, friction));
            config.fixture.restitution = ((float) Math.Max(0, restitution));
            config.circle = "Circle".Equals(shape);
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
            GDGameLayer layer = ((GDGameLayer) layers.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            Entry entry = this.attach(layer, name);
            GDObject anyType = layer.gdObject;
            entry.seen = this.frame;
            if (entry.x != anyType.X() || entry.y != anyType.Y() || entry.angle != anyType.Angle()) {
                entry.body.setTransform(this.center(anyType), ((float) ((anyType.Angle()) * 0.017453292519943295)));
                entry.body.setAwake(true);
            }
        }
    }

    public virtual void configureActivation(string anyType, string behavior)
    {
        this.templates.get(anyType).activationName = behavior;
    }

    public virtual void anchor(string anyType, string point, double x, double y)
    {
        if (this.frame == 1) {
            this.templates.get(anyType).anchors.put(point, Vec2.of(((float) x), ((float) y)));
        }
    }

    public virtual bool hasAnchor(GDGameLayer layer, string name)
    {
        return this.bodies.containsKey(layer) && (this.bodies.get(layer).config.anchors.containsKey(name) || string.Equals("Centre", name, StringComparison.OrdinalIgnoreCase) || string.Equals("Center", name, StringComparison.OrdinalIgnoreCase));
    }

    public virtual double anchorValue(GDGameLayer layer, string name, bool horizontal)
    {
        Entry entry = this.bodies.get(layer);
        GDObject anyType = layer.gdObject;
        if (!entry.config.anchors.containsKey(name)) {
            return (horizontal ? anyType.CenterX() : anyType.CenterY());
        }
        Vec2 point = entry.config.anchors.get(name);
        Vec2 local = this.point(point.x * JavaOps.abs(anyType.scaleX) - anyType.width * 0.5, point.y * JavaOps.abs(anyType.scaleY) - anyType.height * 0.5);
        Vec2 worldPoint = entry.body.getWorldPoint(local);
        return this.scale * ((horizontal ? worldPoint.x : worldPoint.y));
    }

    private Vec2 point(double x, double y)
    {
        return Vec2.of(((float) (x / ((double) this.scale))), ((float) (y / ((double) this.scale))));
    }

    private Vec2 center(GDObject anyType)
    {
        return this.point(JavaOps.plus(anyType.X(), anyType.width * 0.5), JavaOps.plus(anyType.Y(), anyType.height * 0.5));
    }

    private Entry attach(GDGameLayer layer, string name)
    {
        if (this.bodies.containsKey(layer)) {
            return this.bodies.get(layer);
        }
        Config config = this.templates.get(name);
        if (config == null) {
            throw new InvalidOperationException("Missing Physics2 definition " + JavaText.of(name));
        }
        GDObject anyType = layer.gdObject;
        config.body.position.set(this.center(anyType));
        config.body.angle = ((float) ((anyType.Angle()) * 0.017453292519943295));
        Body body = this.world.createBody(config.body);
        if (config.circle) {
            CircleShape circle = new CircleShape();
            circle.m_p.set(this.point(config.offsetX, config.offsetY));
            double radius = (config.width > 0 ? config.width : (anyType.width + anyType.height) * 0.25);
            circle.m_radius = ((float) (Math.Max(0.1, radius) / this.scale));
            config.fixture.shape = circle;
        } else {
            PolygonShape rectangle = new PolygonShape();
            double w = (config.width > 0 ? config.width : anyType.width);
            double h = (config.height > 0 ? config.height : anyType.height);
            rectangle.setAsOrientedBox(((float) (Math.Max(0.1, w) * 0.5 / this.scale)), ((float) (Math.Max(0.1, h) * 0.5 / this.scale)), this.point(config.offsetX, config.offsetY), 0);
            config.fixture.shape = rectangle;
        }
        body.createFixture(config.fixture);
        Entry entry = new Entry(body, config, anyType);
        entry.seen = this.frame;
        this.bodies.put(layer, entry);
        return entry;
    }

    // collision filtering, while a bounded impulse follows the requested relative pose.
    public class Drive
    {
        public readonly Vec2 offset;
        public float angle;
        public float force;
        public float torque;
        public float correction;
        public Drive(GDInstruction data, float scale)
        {
            this.offset = Vec2.of(((float) data.n(3)) / scale, ((float) data.n(4)) / scale);
            this.angle = ((float) ((data.n(5)) * 0.017453292519943295));
            this.force = ((float) Math.Max(0, data.n(6)));
            this.torque = ((float) Math.Max(0, data.n(7)));
            this.correction = (data.p(8).length() == 0 ? 0.3f : ((float) Math.Max(0, Math.Min(1, data.n(8)))));
        }

        public virtual void step(Joint joint, float dt)
        {
            Body a = joint.getBodyA();
            Body b = joint.getBodyB();
            Vec2 target = a.getWorldPoint(this.offset);
            Vec2 error = target.sub(b.getPosition());
            Vec2 desired = error.mulLocal(this.correction / dt).addLocal(a.getLinearVelocityFromWorldPoint(target)).subLocal(b.getLinearVelocity());
            float speed = desired.normalize();
            float arm = Vec2.cross(target.sub(a.getWorldCenter()), desired);
            float inverse = a.m_invMass + b.m_invMass + arm * arm * a.m_invI;
            if (inverse > 0f && speed > 0f) {
                Vec2 impulse_swtLocal0 = desired.mulLocal(Math.Min(this.force * dt, speed / inverse));
                b.applyLinearImpulse(impulse_swtLocal0, b.getWorldCenter());
                a.applyLinearImpulse(impulse_swtLocal0.negate(), target);
            }
            float angularInverse = a.m_invI + b.m_invI;
            if (angularInverse > 0f) {
                float delta = a.getAngle() + this.angle - b.getAngle();
                float required = (delta * this.correction / dt + a.getAngularVelocity() - b.getAngularVelocity()) / angularInverse;
                float impulse_swtLocal1 = Math.Max(-this.torque * dt, Math.Min(this.torque * dt, required));
                b.applyAngularImpulse(impulse_swtLocal1);
                a.applyAngularImpulse(-impulse_swtLocal1);
            }
        }

    }
    private readonly IdentityHashMap<Joint, Drive> drives = new IdentityHashMap<Joint, Drive>();
    // throws Exception
    public virtual int connect(string type, GDGameLayer first, GDGameLayer second, GDInstruction data)
    {
        if (first == second) {
            return 0;
        }
        Body a = this.body(first);
        Body b = this.body(second);
        if (type.Equals("Physics2::AddMotorJoint")) {
            FrictionJointDef link = new FrictionJointDef();
            link.bodyA = a;
            link.bodyB = b;
            link.collideConnected = GDPhysicsJoints.enabled(data.p(9));
            Drive drive = new Drive(data, this.scale);
            Joint handle = this.world.createJoint(link);
            this.drives.put(handle, drive);
            return this.add(handle);
        }
        return this.add(this.world.createJoint(GDPhysicsJoints.create(type, a, b, data, this.scale)));
    }

    // throws Exception
    public virtual int gear(GDInstruction data)
    {
        Joint first = this.joints.get(((int) data.n(2)));
        Joint second = this.joints.get(((int) data.n(3)));
        if (first == second || !(first is RevoluteJoint || first is PrismaticJoint) || !(second is RevoluteJoint || second is PrismaticJoint)) {
            return 0;
        }
        GearJointDef gear = new GearJointDef();
        gear.joint1 = first;
        gear.joint2 = second;
        gear.bodyA = first.getBodyB();
        gear.bodyB = second.getBodyB();
        gear.ratio = (data.p(4).length() == 0 ? 1 : ((float) data.n(4)));
        gear.collideConnected = GDPhysicsJoints.enabled(data.p(5));
        return this.add(this.world.createJoint(gear));
    }

    private float inverseStep = 60f;
    public virtual bool sleeping(GDGameLayer layer)
    {
        return this.bodies.containsKey(layer) && !this.body(layer).isAwake();
    }

    public virtual bool firstJointBody(GDGameLayer layer, int id)
    {
        return this.joints.containsKey(id) && this.bodies.containsKey(layer) && this.joints.get(id).getBodyA() == this.body(layer);
    }

    // throws Exception
    public virtual void changeGravityY(GDInstruction data)
    {
        this.gravity(this.world.getGravity().x, data.speedValue(this.world.getGravity().y, 2));
    }

    public virtual double jointValue(string property, int id)
    {
        Joint joint = this.joints.get(id);
        if (this.drives.containsKey(joint)) {
            Drive drive = this.drives.get(joint);
            if ("MotorJointOffsetX".Equals(property)) {
                return drive.offset.x * this.scale;
            }
            if ("MotorJointOffsetY".Equals(property)) {
                return drive.offset.y * this.scale;
            }
            if ("MotorJointAngularOffset".Equals(property)) {
                return ((drive.angle) * 57.29577951308232);
            }
            if ("MotorJointMaxForce".Equals(property)) {
                return drive.force;
            }
            if ("MotorJointMaxTorque".Equals(property)) {
                return drive.torque;
            }
            if ("MotorJointCorrectionFactor".Equals(property)) {
                return drive.correction;
            }
            return 0.0;
        }
        return GDPhysicsJointSettings.read(this.joints, joint, property, this.scale, this.inverseStep);
    }

    // throws Exception
    public virtual void adjustJoint(string type, GDInstruction data)
    {
        int id = ((int) data.n(2));
        if (!this.joints.containsKey(id)) {
            return;
        }
        Joint joint = this.joints.get(id);
        string property = type.Substring("Physics2::".Length);
        joint.getBodyA().setAwake(true);
        joint.getBodyB().setAwake(true);
        if (property.startsWith("Enable")) {
            bool enabled = GDPhysicsJoints.enabled(data.p(3));
            if (joint is RevoluteJoint) {
                if (property.Equals("EnableRevoluteJointLimits")) {
                    (((RevoluteJoint) joint)).enableLimit(enabled);
                } else if (property.Equals("EnableRevoluteJointMotor")) {
                    (((RevoluteJoint) joint)).enableMotor(enabled);
                }
            } else if (joint is PrismaticJoint) {
                if (property.Equals("EnablePrismaticJointLimits")) {
                    (((PrismaticJoint) joint)).enableLimit(enabled);
                } else if (property.Equals("EnablePrismaticJointMotor")) {
                    (((PrismaticJoint) joint)).enableMotor(enabled);
                }
            } else if (joint is WheelJoint && property.Equals("EnableWheelJointMotor")) {
                (((WheelJoint) joint)).enableMotor(enabled);
            }
        } else if (property.Equals("RevoluteJointLimits") && joint is RevoluteJoint) {
            float lower_swtLocal3 = ((float) ((data.n(3)) * 0.017453292519943295));
            float upper_swtLocal5 = ((float) ((data.n(4)) * 0.017453292519943295));
            if (lower_swtLocal3 <= upper_swtLocal5) {
                (((RevoluteJoint) joint)).setLimits(lower_swtLocal3, upper_swtLocal5);
            }
        } else if (property.Equals("PrismaticJointLimits") && joint is PrismaticJoint) {
            float lower_swtLocal2 = ((float) data.n(3)) / this.scale;
            float upper_swtLocal4 = ((float) data.n(4)) / this.scale;
            if (lower_swtLocal2 <= upper_swtLocal4) {
                (((PrismaticJoint) joint)).setLimits(lower_swtLocal2, upper_swtLocal4);
            }
        } else if (this.drives.containsKey(joint)) {
            Drive drive = this.drives.get(joint);
            if (property.Equals("MotorJointOffset")) {
                drive.offset.setXY(((float) data.n(3)) / this.scale, ((float) data.n(4)) / this.scale);
            } else {
                float value = ((float) data.speedValue(this.jointValue(property, id), 3));
                if (property.Equals("MotorJointMaxForce") && value >= 0f) {
                    drive.force = value;
                } else if (property.Equals("MotorJointMaxTorque") && value >= 0f) {
                    drive.torque = value;
                } else if (property.Equals("MotorJointCorrectionFactor") && value >= 0f && value <= 1f) {
                    drive.correction = value;
                } else if (property.Equals("MotorJointAngularOffset")) {
                    drive.angle = ((float) ((value) * 0.017453292519943295));
                }
            }
        } else {
            GDPhysicsJointSettings.update(joint, property, data.speedValue(this.jointValue(property, id), 3), this.scale);
        }
    }

    private int add(Joint joint)
    {
        int id = ++this.sequence;
        this.joints.put(id, joint);
        joint.getBodyB().setAwake(true);
        return id;
    }

    public virtual int mouse(GDGameLayer layer, double x, double y, double force, double frequency, double damping)
    {
        MouseJointDef joint = new MouseJointDef();
        joint.bodyA = this.@fixed;
        joint.bodyB = this.attach(layer, layer.gdObject.name).body;
        joint.target.set(this.point(x, y));
        joint.maxForce = ((float) Math.Max(0, force));
        joint.frequencyHz = (frequency > 0.0 ? ((float) frequency) : 1);
        joint.dampingRatio = ((float) Math.Max(0, damping));
        return this.add(this.world.createJoint(joint));
    }

    public virtual void target(int id, double x, double y)
    {
        if (this.joints.get(id) is MouseJoint) {
            (((MouseJoint) this.joints.get(id))).setTarget(this.point(x, y));
        }
    }

    public virtual void remove(int id)
    {
        if (this.joints.containsKey(id)) {
            Joint joint = this.joints.remove(id);
            this.drives.remove(joint);
            this.world.destroyJoint(joint);
        }
    }

    public virtual int pivot(GDGameLayer layer, double x, double y, bool limit, double reference, double lower, double upper, bool motor, double speed, double torque)
    {
        RevoluteJointDef joint = new RevoluteJointDef();
        joint.initialize(this.@fixed, this.attach(layer, layer.gdObject.name).body, this.point(x, y));
        joint.referenceAngle = ((float) ((reference) * 0.017453292519943295));
        joint.enableLimit = limit;
        joint.lowerAngle = ((float) ((lower) * 0.017453292519943295));
        joint.upperAngle = ((float) ((upper) * 0.017453292519943295));
        joint.enableMotor = motor;
        joint.motorSpeed = ((float) ((speed) * 0.017453292519943295));
        joint.maxMotorTorque = ((float) torque);
        return this.add(this.world.createJoint(joint));
    }

    public virtual double reactionForce(int id)
    {
        if (!this.joints.containsKey(id)) {
            return 0.0;
        }
        Vec2 force = new Vec2();
        this.joints.get(id).getReactionForce(60, force);
        return ((double) force.length());
    }

    private Body body(GDGameLayer layer)
    {
        return this.attach(layer, layer.gdObject.name).body;
    }

    public virtual bool stationary(GDGameLayer layer)
    {
        return this.body(layer).getType() == BodyType.STATIC;
    }

    public virtual void stationaryMode(GDGameLayer layer)
    {
        this.body(layer).setType(BodyType.STATIC);
    }

    public virtual void fixedRotation(GDGameLayer layer, bool @fixed)
    {
        Body body = this.body(layer);
        if (body.isFixedRotation() != @fixed) {
            if (@fixed) {
                body.setAngularVelocity(0);
            }
            body.setFixedRotation(@fixed);
            body.setAwake(true);
        }
    }

    public virtual void resizeCircle(GDGameLayer layer, int diameter)
    {
        Entry entry = this.bodies.get(layer);
        if (entry == null || !entry.config.circle) {
            return;
        }
        CircleShape circle = new CircleShape();
        circle.m_p.set(this.point(entry.config.offsetX, entry.config.offsetY));
        circle.m_radius = ((float) (Math.Max(0.1, ((double) diameter) * 0.5) / this.scale));
        entry.config.fixture.shape = circle;
        entry.body.destroyFixture(entry.body.getFixtureList());
        entry.body.createFixture(entry.config.fixture);
        entry.body.setTransform(this.center(layer.gdObject), entry.body.getAngle());
    }

    public virtual double velocity(GDGameLayer layer, bool velocityX)
    {
        Vec2 v = this.body(layer).getLinearVelocity();
        return ((velocityX ? v.x : v.y)) * this.scale;
    }

    public virtual void velocity(GDGameLayer layer, double x, double y)
    {
        Body body = this.body(layer);
        body.setLinearVelocity(this.point(x, y));
        body.setAwake(true);
    }

    public virtual double damping(GDGameLayer layer)
    {
        return this.body(layer).getLinearDamping();
    }

    public virtual void damping(GDGameLayer layer, double value)
    {
        this.body(layer).setLinearDamping(((float) Math.Max(0, value)));
    }

    public virtual void torque(GDGameLayer layer, double value)
    {
        this.body(layer).applyTorque(((float) value));
    }

    public virtual bool dragging(GDGameLayer layer)
    {
        return this.bodies.containsKey(layer) && this.bodies.get(layer).dragId > 0;
    }

    public virtual void release(GDGameLayer layer)
    {
        if (this.dragging(layer)) {
            Entry entry = this.bodies.get(layer);
            this.remove(entry.dragId);
            entry.dragId = 0;
        }
    }

    public virtual void dragButton(GDGameLayer layer, string name)
    {
        if (this.bodies.containsKey(layer)) {
            this.bodies.get(layer).config.button = name;
        }
    }

    public virtual void dragSetting(GDGameLayer layer, string property, double value)
    {
        if (!this.bodies.containsKey(layer)) {
            return;
        }
        Config config = this.bodies.get(layer).config;
        if ("SetMaxForce".Equals(property)) {
            config.force = value;
        }
        if ("SetFrequency".Equals(property)) {
            config.frequency = value;
        }
        if ("SetDamping".Equals(property)) {
            config.damping = value;
        }
    }

    public virtual double mass(GDGameLayer layer)
    {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(layer.gdObject.name)) {
            return 0.0;
        }
        Body body = this.body(layer);
        body.setAwake(true);
        return body.getMass();
    }

    public virtual double massCenter(GDGameLayer layer, bool horizontal)
    {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(layer.gdObject.name)) {
            return (horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY());
        }
        Vec2 center = this.body(layer).getWorldCenter();
        return ((horizontal ? center.x : center.y)) * this.scale;
    }

    public virtual void impulseToward(GDGameLayer layer, double magnitude, double x, double y, double px, double py)
    {
        Vec2 position = this.body(layer).getPosition();
        double angle = Math.Atan2(y / ((double) this.scale) - position.y, x / ((double) this.scale) - position.x);
        this.impulseAt(layer, magnitude * Math.Cos(angle), magnitude * Math.Sin(angle), px, py);
    }

    public virtual void impulseAt(GDGameLayer layer, double x, double y, double px, double py)
    {
        this.body(layer).applyLinearImpulse(Vec2.of(((float) x), ((float) y)), this.point(px, py));
    }

    public virtual void forceAt(GDGameLayer layer, double x, double y, double px, double py)
    {
        this.body(layer).applyForce(Vec2.of(((float) x), ((float) y)), this.point(px, py));
    }

    public virtual void dynamic(GDGameLayer layer)
    {
        this.attach(layer, layer.gdObject.name).body.setType(BodyType.DYNAMIC);
    }

    public virtual void force(GDGameLayer layer, double strength, double x, double y, double px, double py)
    {
        Body body = this.attach(layer, layer.gdObject.name).body;
        Vec2 direction = this.point(x, y).sub(body.getPosition());
        if (direction.normalize() > 0) {
            body.applyForce(direction.mulLocal(((float) strength)), this.point(px, py));
        }
    }

    public virtual bool touching(GDGameLayer layer, ArrayList<GDGameLayer> others, bool started)
    {
        foreach (GDGameLayer other in others) {
            if (this.touching(layer, other, started)) {
                return true;
            }
        }
        return false;
    }

    public virtual bool touching(GDGameLayer layer, GDGameLayer other, bool started)
    {
        if (!this.bodies.containsKey(layer)) {
            return false;
        }
        Entry entry = this.bodies.get(layer);
        if (!entry.trackingContacts) {
            entry.trackingContacts = true;
            entry.contacts.sample(entry.body);
        }
        return this.bodies.containsKey(other) && entry.contacts.touching(this.bodies.get(other).body, started);
    }

    // throws Exception
    public virtual void step(GDInstructionState state, long elapsed)
    {
        this.contactQueries.clear();
        Iterator<GDGameLayer> it = this.bodies.keySet().iterator();
        while (it.hasNext()) {
            GDGameLayer layer_swtLocal6 = it.next();
            Entry entry_swtLocal8 = this.bodies.get(layer_swtLocal6);
            if (entry_swtLocal8.seen == this.frame && !layer_swtLocal6.isDestroyed()) {
                GDObject anyType_swtLocal12 = layer_swtLocal6.gdObject;
                bool moved = (entry_swtLocal8.x != anyType_swtLocal12.X() || entry_swtLocal8.y != anyType_swtLocal12.Y()) && state.eventForces.speed(layer_swtLocal6) > 0;
                if (moved || entry_swtLocal8.angle != anyType_swtLocal12.Angle()) {
                    Vec2 position_swtLocal14 = (moved ? this.center(anyType_swtLocal12) : entry_swtLocal8.body.getPosition());
                    entry_swtLocal8.body.setTransform(position_swtLocal14, ((float) ((anyType_swtLocal12.Angle()) * 0.017453292519943295)));
                    entry_swtLocal8.body.setAwake(true);
                }
            }
            if (entry_swtLocal8.seen != this.frame || layer_swtLocal6.isDestroyed()) {
                Iterator<Joint> joints = this.joints.values().iterator();
                while (joints.hasNext()) {
                    Joint joint_swtLocal16 = joints.next();
                    if (joint_swtLocal16.getBodyB() == entry_swtLocal8.body || joint_swtLocal16.getBodyA() == entry_swtLocal8.body) {
                        this.drives.remove(joint_swtLocal16);
                        joints.remove();
                    }
                }
                this.world.destroyBody(entry_swtLocal8.body);
                it.remove();
                continue;
            }
            Config config = entry_swtLocal8.config;
            if (config.activationName.length() > 0) {
                bool active = state.enabled(layer_swtLocal6, config.activationName);
                if (entry_swtLocal8.body.isActive() != active) {
                    if (active) {
                        entry_swtLocal8.body.setTransform(this.center(layer_swtLocal6.gdObject), ((float) ((layer_swtLocal6.gdObject.Angle()) * 0.017453292519943295)));
                        entry_swtLocal8.body.setAwake(true);
                    }
                    entry_swtLocal8.body.setActive(active);
                }
                if (!active) {
                    if (entry_swtLocal8.dragId > 0) {
                        this.remove(entry_swtLocal8.dragId);
                        entry_swtLocal8.dragId = 0;
                    }
                    entry_swtLocal8.contacts.begin(entry_swtLocal8.body);
                    continue;
                }
            }
            if (entry_swtLocal8.trackingContacts) {
                this.contactQueries.add(entry_swtLocal8);
            }
            if (!config.draggable) {
                continue;
            }
            if (entry_swtLocal8.dragId == 0 && state.touchStarted && state.pointerDown(config.button)) {
                entry_swtLocal8.dragPointer = state.physicsPress(layer_swtLocal6);
                if (entry_swtLocal8.dragPointer != GDInstructionState.NO_PHYSICS_POINTER) {
                    entry_swtLocal8.dragId = this.mouse(layer_swtLocal6, state.physicsPointer(layer_swtLocal6, entry_swtLocal8.dragPointer, true, true), state.physicsPointer(layer_swtLocal6, entry_swtLocal8.dragPointer, true, false), config.force, config.frequency, config.damping);
                }
            }
            if (entry_swtLocal8.dragId > 0) {
                if (state.pointerDown(config.button) && state.physicsHeld(entry_swtLocal8.dragPointer)) {
                    this.target(entry_swtLocal8.dragId, state.physicsPointer(layer_swtLocal6, entry_swtLocal8.dragPointer, false, true), state.physicsPointer(layer_swtLocal6, entry_swtLocal8.dragPointer, false, false));
                } else {
                    this.remove(entry_swtLocal8.dragId);
                    entry_swtLocal8.dragId = 0;
                }
            }
        }
        if (elapsed <= 0L) {
            return;
        }
        if (this.rate == 0.0) {
            this.world.clearForces();
            return;
        }
        float seconds = ((float) (Math.Min(100, elapsed) * this.rate / 1000));
        foreach (Entry entry_swtLocal9 in this.contactQueries) {
            entry_swtLocal9.contacts.begin(entry_swtLocal9.body);
        }
        int steps = Math.Min(60, Math.Max(1, ((int) Math.Ceiling(seconds * 60f))));
        for (int frameIndex = 0; frameIndex < steps; frameIndex++) {
            if (!this.drives.isEmpty()) {
                foreach (Joint joint_swtLocal17 in this.drives.keySet()) {
                    this.drives.get(joint_swtLocal17).step(joint_swtLocal17, seconds / ((float) steps));
                }
            }
            if (seconds > 0f) {
                this.inverseStep = ((float) steps) / seconds;
            }
            this.pool.step(this.world, seconds / ((float) steps), 8, 4);
            foreach (Entry entry_swtLocal10 in this.contactQueries) {
                entry_swtLocal10.contacts.sample(entry_swtLocal10.body);
            }
        }
        this.world.clearForces();
        foreach (GDGameLayer layer_swtLocal7 in this.bodies.keySet()) {
            Entry entry_swtLocal11 = this.bodies.get(layer_swtLocal7);
            if (!entry_swtLocal11.body.isActive() || entry_swtLocal11.body.getType() == BodyType.STATIC) {
                continue;
            }
            GDObject anyType_swtLocal13 = layer_swtLocal7.gdObject;
            Vec2 position_swtLocal15 = entry_swtLocal11.body.getPosition();
            entry_swtLocal11.x = global::java.lang.JavaMath.round(position_swtLocal15.x * this.scale - anyType_swtLocal13.width * 0.5f);
            entry_swtLocal11.y = global::java.lang.JavaMath.round(position_swtLocal15.y * this.scale - anyType_swtLocal13.height * 0.5f);
            entry_swtLocal11.angle = ((short) global::java.lang.JavaMath.round(((entry_swtLocal11.body.getAngle()) * 57.29577951308232) % 360));
            layer_swtLocal7.setPosition(entry_swtLocal11.x, entry_swtLocal11.y, layer_swtLocal7.getZP());
            if (entry_swtLocal11.angle != anyType_swtLocal13.Angle()) {
                anyType_swtLocal13.setAngle(entry_swtLocal11.angle, layer_swtLocal7);
            }
            layer_swtLocal7.updateGDObject(elapsed);
            entry_swtLocal11.angle = anyType_swtLocal13.Angle();
        }
        foreach (string camera in this.cameraTargets.keySet()) {
            GDGameLayer target = this.cameraTargets.get(camera);
            if (this.bodies.containsKey(target) && !target.isDestroyed()) {
                GDObject focus = target.gdObject;
                GDUtil util = GDUtil.getInstance();
                state.centerWorldView(camera, focus.X() + focus.width / 2 - util.SceneWindowWidth() / 2, focus.Y() + focus.height / 2 - util.SceneWindowHeight() / 2);
            }
        }
        this.cameraTargets.clear();
    }

    public GDPhysicsWorld()
    {
        this.world = World.withPool(Vec2.of(0, 9.8f), this.pool);
        this.@fixed = this.world.createBody(new BodyDef());
    }

}

