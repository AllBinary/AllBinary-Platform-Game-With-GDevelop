// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDPhysicsWorld;

import jall;
static import java_util_ArrayList;
static import java_util_HashMap;
static import java_util_IdentityHashMap;
static import java_util_Iterator;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_layout_GDUtil;
static import org_allbinary_util_BasicArrayList;
static import org_jbox2d_collision_shapes_CircleShape;
static import org_jbox2d_collision_shapes_PolygonShape;
static import org_jbox2d_common_Vec2;
static import org_jbox2d_dynamics_Body;
static import org_jbox2d_dynamics_BodyDef;
static import org_jbox2d_dynamics_BodyType;
static import org_jbox2d_dynamics_FixtureDef;
static import org_jbox2d_dynamics_World;
static import org_jbox2d_dynamics_joints_FrictionJointDef;
static import org_jbox2d_dynamics_joints_GearJointDef;
static import org_jbox2d_dynamics_joints_Joint;
static import org_jbox2d_dynamics_joints_PrismaticJoint;
static import org_jbox2d_dynamics_joints_RevoluteJoint;
static import org_jbox2d_dynamics_joints_WheelJoint;
static import org_jbox2d_dynamics_joints_MouseJoint;
static import org_jbox2d_dynamics_joints_MouseJointDef;
static import org_jbox2d_dynamics_joints_RevoluteJointDef;
static import org_allbinary_game_canvas_GDPhysicsPool;
static import org_allbinary_game_canvas_GDInstructionState;
static import org_allbinary_game_canvas_GDPhysicsContacts;
static import org_allbinary_game_canvas_GDInstruction;
static import org_allbinary_game_canvas_GDPhysicsJoints;
static import org_allbinary_game_canvas_GDPhysicsJointSettings;

//One Box2D world per active scene. Only layouts with Physics2 request this class.
final class GDPhysicsWorld : JObjectBase
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias HashMap = java_util_HashMap.HashMap;
    alias IdentityHashMap = java_util_IdentityHashMap.IdentityHashMap;
    alias Iterator = java_util_Iterator.Iterator;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDUtil = org_allbinary_game_layout_GDUtil.GDUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias CircleShape = org_jbox2d_collision_shapes_CircleShape.CircleShape;
    alias PolygonShape = org_jbox2d_collision_shapes_PolygonShape.PolygonShape;
    alias Vec2 = org_jbox2d_common_Vec2.Vec2;
    alias Body = org_jbox2d_dynamics_Body.Body;
    alias BodyDef = org_jbox2d_dynamics_BodyDef.BodyDef;
    alias BodyType = org_jbox2d_dynamics_BodyType.BodyType;
    alias FixtureDef = org_jbox2d_dynamics_FixtureDef.FixtureDef;
    alias World = org_jbox2d_dynamics_World.World;
    alias FrictionJointDef = org_jbox2d_dynamics_joints_FrictionJointDef.FrictionJointDef;
    alias GearJointDef = org_jbox2d_dynamics_joints_GearJointDef.GearJointDef;
    alias Joint = org_jbox2d_dynamics_joints_Joint.Joint;
    alias PrismaticJoint = org_jbox2d_dynamics_joints_PrismaticJoint.PrismaticJoint;
    alias RevoluteJoint = org_jbox2d_dynamics_joints_RevoluteJoint.RevoluteJoint;
    alias WheelJoint = org_jbox2d_dynamics_joints_WheelJoint.WheelJoint;
    alias MouseJoint = org_jbox2d_dynamics_joints_MouseJoint.MouseJoint;
    alias MouseJointDef = org_jbox2d_dynamics_joints_MouseJointDef.MouseJointDef;
    alias RevoluteJointDef = org_jbox2d_dynamics_joints_RevoluteJointDef.RevoluteJointDef;
    alias GDPhysicsPool = org_allbinary_game_canvas_GDPhysicsPool.GDPhysicsPool;
    alias GDInstructionState = org_allbinary_game_canvas_GDInstructionState.GDInstructionState;
    alias GDPhysicsContacts = org_allbinary_game_canvas_GDPhysicsContacts.GDPhysicsContacts;
    alias GDInstruction = org_allbinary_game_canvas_GDInstruction.GDInstruction;
    alias GDPhysicsJoints = org_allbinary_game_canvas_GDPhysicsJoints.GDPhysicsJoints;
    alias GDPhysicsJointSettings = org_allbinary_game_canvas_GDPhysicsJointSettings.GDPhysicsJointSettings;
    private GDPhysicsPool pool; alias pool_jfield = pool;
    private World world; alias world_jfield = world;
    private Body fixed; alias fixed_jfield = fixed;
    private IdentityHashMap bodies; alias bodies_jfield = bodies;
    private ArrayList contactQueries; alias contactQueries_jfield = contactQueries;
    private HashMap joints; alias joints_jfield = joints;
    private HashMap cameraTargets; alias cameraTargets_jfield = cameraTargets;
    private HashMap templates; alias templates_jfield = templates;
    private int sequence; alias sequence_jfield = sequence;
    private float scale = 100.0f; alias scale_jfield = scale;
    private double rate = 1.0; alias rate_jfield = rate;
    private int frame; alias frame_jfield = frame;
    private IdentityHashMap drives; alias drives_jfield = drives;
    private float inverseStep = 60.0f; alias inverseStep_jfield = inverseStep;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDPhysicsWorld()
{
    this.pool = new GDPhysicsPool();
    this.world = World.withPool(Vec2.of(0, 9.80000019073486328125f), this.pool);
    this.fixed = this.world.createBody(new BodyDef());
    this.bodies = new IdentityHashMap();
    this.contactQueries = new ArrayList();
    this.joints = new HashMap();
    this.cameraTargets = new HashMap();
    this.templates = new HashMap();
    this.drives = new IdentityHashMap();
}

this()
{
    this.jfields_GDPhysicsWorld();
}
    

    void followCamera(string name, GDGameLayer layer)
    {
        this.cameraTargets.put(jbox(name), layer);
    }
    

    double timeScale()
    {
        return this.rate;
    }
    

    void timeScale(double rate)
    {
        if (rate >= 0.0) {
            this.rate = rate;
        }
    }
    

    void gravity(double x, double y)
    {
        this.world.setGravity(Vec2.of(cast(float) (x), cast(float) (y)));
        foreach (GDPhysicsWorld.Entry entry; jiterableOf!(GDPhysicsWorld.Entry)(this.bodies.values())) {
            entry.body_.setAwake(true);
        }
    }
    

    bool ready()
    {
        return this.frame > 0;
    }
    

    void restorePlacement(GDGameLayer layer)
    {
        if (!this.bodies.containsKey(layer)) {
            return;
        }
        GDPhysicsWorld.Entry entry = jcast!(GDPhysicsWorld.Entry)(this.bodies.get(layer));
        GDObject anyType = layer.gdObject;
        entry.x = anyType.X();
        entry.y = anyType.Y();
        entry.angle_jfield = anyType.Angle();
        entry.body_.setTransform(this.center(anyType), cast(float) (Math.toRadians(entry.angle_jfield)));
        entry.body_.setLinearVelocity(new Vec2());
        entry.body_.setAngularVelocity(0);
        entry.body_.setAwake(true);
    }
    

    void begin(double scale, double gravityX, double gravityY)
    {
        this.cameraTargets.clear();
        if (this.frame == 0) {
            this.scale = (scale > 0.0 ? cast(float) (scale) : 100);
            this.world.setGravity(Vec2.of(cast(float) (gravityX), cast(float) (gravityY)));
            this.world.setAutoClearForces(false);
        }
        this.frame++;
    }
    

    void bind(BasicArrayList layers, string name, string bodyType, string shape, double width, double height, double offsetX, double offsetY, double density, double friction, double restitution, double gravityScale, double linearDamping, double angularDamping, bool fixedRotation, bool bullet, bool canSleep, int category, int mask, bool draggable, string button, double force, double frequency, double damping)
    {
        if (!this.templates.containsKey(jbox(name))) {
            GDPhysicsWorld.Config config = new GDPhysicsWorld.Config();
            config.body_.type = (jstring_equals("Static", bodyType) ? BodyType.STATIC : (jstring_equals("Kinematic", bodyType) ? BodyType.KINEMATIC : BodyType.DYNAMIC));
            config.body_.bullet = bullet;
            config.body_.fixedRotation = fixedRotation;
            config.body_.allowSleep = canSleep;
            config.body_.gravityScale = cast(float) (gravityScale);
            config.body_.linearDamping = cast(float) (linearDamping);
            config.body_.angularDamping = cast(float) (angularDamping);
            config.fixture.filter.categoryBits = category;
            config.fixture.filter.maskBits = mask;
            config.fixture.density = cast(float) (Math.max(0, density));
            config.fixture.friction = cast(float) (Math.max(0, friction));
            config.fixture.restitution = cast(float) (Math.max(0, restitution));
            config.circle = jstring_equals("Circle", shape);
            config.width_jfield = width;
            config.height_jfield = height;
            config.offsetX = offsetX;
            config.offsetY = offsetY;
            config.draggable = draggable;
            config.button = button;
            config.force = force;
            config.frequency = frequency;
            config.damping = damping;
            this.templates.put(jbox(name), config);
        }
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer layer = jcast!(GDGameLayer)(layers.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            GDPhysicsWorld.Entry entry = this.attach(layer, name);
            GDObject anyType = layer.gdObject;
            entry.seen = this.frame;
            if (entry.x != anyType.X() || entry.y != anyType.Y() || entry.angle_jfield != anyType.Angle()) {
                entry.body_.setTransform(this.center(anyType), cast(float) (Math.toRadians(anyType.Angle())));
                entry.body_.setAwake(true);
            }
        }
    }
    

    void configureActivation(string anyType, string behavior)
    {
        (jcast!(GDPhysicsWorld.Config)(this.templates.get(jbox(anyType)))).activationName = behavior;
    }
    

    void anchor(string anyType, string point, double x, double y)
    {
        if (this.frame == 1) {
            (jcast!(GDPhysicsWorld.Config)(this.templates.get(jbox(anyType)))).anchors.put(jbox(point), Vec2.of(cast(float) (x), cast(float) (y)));
        }
    }
    

    bool hasAnchor(GDGameLayer layer, string name)
    {
        return this.bodies.containsKey(layer) && ((jcast!(GDPhysicsWorld.Entry)(this.bodies.get(layer))).config.anchors.containsKey(jbox(name)) || jstring_equalsIgnoreCase("Centre", name) || jstring_equalsIgnoreCase("Center", name));
    }
    

    double anchorValue(GDGameLayer layer, string name, bool horizontal)
    {
        GDPhysicsWorld.Entry entry = jcast!(GDPhysicsWorld.Entry)(this.bodies.get(layer));
        GDObject anyType = layer.gdObject;
        if (!entry.config.anchors.containsKey(jbox(name))) {
            return cast(double) ((horizontal ? anyType.CenterX() : anyType.CenterY()));
        }
        Vec2 point = jcast!(Vec2)(entry.config.anchors.get(jbox(name)));
        Vec2 local = this.point(point.x * Math.abs(anyType.scaleX) - cast(double) (anyType.width_jfield) * 0.5, point.y * Math.abs(anyType.scaleY) - cast(double) (anyType.height_jfield) * 0.5);
        Vec2 worldPoint = entry.body_.getWorldPoint(local);
        return cast(double) (this.scale * ((horizontal ? worldPoint.x : worldPoint.y)));
    }
    

    private Vec2 point(double x, double y)
    {
        return Vec2.of(cast(float) ((x / cast(double) (this.scale))), cast(float) ((y / cast(double) (this.scale))));
    }
    

    private Vec2 center(GDObject anyType)
    {
        return this.point(cast(double) (anyType.X()) + cast(double) (anyType.width_jfield) * 0.5, cast(double) (anyType.Y()) + cast(double) (anyType.height_jfield) * 0.5);
    }
    

    private GDPhysicsWorld.Entry attach(GDGameLayer layer, string name)
    {
        if (this.bodies.containsKey(layer)) {
            return (jcast!(GDPhysicsWorld.Entry)(this.bodies.get(layer)));
        }
        GDPhysicsWorld.Config config = jcast!(GDPhysicsWorld.Config)(this.templates.get(jbox(name)));
        if (config is null) {
            throw jthrowable(new JIllegalStateException("Missing Physics2 definition " ~ jstr(name)));
        }
        GDObject anyType = layer.gdObject;
        config.body_.position.set(this.center(anyType));
        config.body_.angle_jfield = cast(float) (Math.toRadians(anyType.Angle()));
        Body body_ = this.world.createBody(config.body_);
        if (config.circle) {
            CircleShape circle = new CircleShape();
            circle.m_p.set(this.point(config.offsetX, config.offsetY));
            double radius = (config.width_jfield > 0 ? config.width_jfield : cast(double) ((anyType.width_jfield + anyType.height_jfield)) * 0.25);
            circle.m_radius = cast(float) ((Math.max(0.1, radius) / this.scale));
            config.fixture.shape = circle;
        } else {
            PolygonShape rectangle = new PolygonShape();
            double w = (config.width_jfield > 0 ? config.width_jfield : anyType.width_jfield);
            double h = (config.height_jfield > 0 ? config.height_jfield : anyType.height_jfield);
            rectangle.setAsOrientedBox(cast(float) ((Math.max(0.1, w) * 0.5 / this.scale)), cast(float) ((Math.max(0.1, h) * 0.5 / this.scale)), this.point(config.offsetX, config.offsetY), 0);
            config.fixture.shape = rectangle;
        }
        body_.createFixture(config.fixture);
        GDPhysicsWorld.Entry entry = new GDPhysicsWorld.Entry(body_, config, anyType);
        entry.seen = this.frame;
        this.bodies.put(layer, entry);
        return entry;
    }
    

    int connect(string type, GDGameLayer first, GDGameLayer second, GDInstruction data)
    {
        if (first is second) {
            return 0;
        }
        Body a = this.body_(first);
        Body b = this.body_(second);
        if (jstring_equals(type, "Physics2::AddMotorJoint")) {
            FrictionJointDef link = new FrictionJointDef();
            link.bodyA = a;
            link.bodyB = b;
            link.collideConnected = GDPhysicsJoints.enabled(data.p(9));
            GDPhysicsWorld.Drive drive = new GDPhysicsWorld.Drive(data, this.scale);
            Joint handle = this.world.createJoint(link);
            this.drives.put(handle, drive);
            return this.add(handle);
        }
        return this.add(this.world.createJoint(GDPhysicsJoints.create(type, a, b, data, this.scale)));
    }
    

    int gear(GDInstruction data)
    {
        Joint first = jcast!(Joint)(this.joints.get(jboxAny(Integer.valueOf(jdoubleToInt(data.n(2))))));
        Joint second = jcast!(Joint)(this.joints.get(jboxAny(Integer.valueOf(jdoubleToInt(data.n(3))))));
        if (first is second || !((jcast!(RevoluteJoint)(first) !is null) || (jcast!(PrismaticJoint)(first) !is null)) || !((jcast!(RevoluteJoint)(second) !is null) || (jcast!(PrismaticJoint)(second) !is null))) {
            return 0;
        }
        GearJointDef gear = new GearJointDef();
        gear.joint1 = first;
        gear.joint2 = second;
        gear.bodyA = first.getBodyB();
        gear.bodyB = second.getBodyB();
        gear.ratio = (jlength(data.p(4)) == 0 ? 1 : cast(float) (data.n(4)));
        gear.collideConnected = GDPhysicsJoints.enabled(data.p(5));
        return this.add(this.world.createJoint(gear));
    }
    

    bool sleeping(GDGameLayer layer)
    {
        return this.bodies.containsKey(layer) && !this.body_(layer).isAwake();
    }
    

    bool firstJointBody(GDGameLayer layer, int id)
    {
        return this.joints.containsKey(jboxAny(Integer.valueOf(id))) && this.bodies.containsKey(layer) && (jcast!(Joint)(this.joints.get(jboxAny(Integer.valueOf(id))))).getBodyA() is this.body_(layer);
    }
    

    void changeGravityY(GDInstruction data)
    {
        this.gravity(this.world.getGravity().x, data.speedValue(this.world.getGravity().y, 2));
    }
    

    double jointValue(string property, int id)
    {
        Joint joint = jcast!(Joint)(this.joints.get(jboxAny(Integer.valueOf(id))));
        if (this.drives.containsKey(joint)) {
            GDPhysicsWorld.Drive drive = jcast!(GDPhysicsWorld.Drive)(this.drives.get(joint));
            if (jstring_equals("MotorJointOffsetX", property)) {
                return drive.offset.x * this.scale;
            }
            if (jstring_equals("MotorJointOffsetY", property)) {
                return drive.offset.y * this.scale;
            }
            if (jstring_equals("MotorJointAngularOffset", property)) {
                return Math.toDegrees(drive.angle_jfield);
            }
            if (jstring_equals("MotorJointMaxForce", property)) {
                return drive.force;
            }
            if (jstring_equals("MotorJointMaxTorque", property)) {
                return drive.torque;
            }
            if (jstring_equals("MotorJointCorrectionFactor", property)) {
                return drive.correction;
            }
            return 0.0;
        }
        return GDPhysicsJointSettings.read(this.joints, joint, property, this.scale, this.inverseStep);
    }
    

    void adjustJoint(string type, GDInstruction data)
    {
        int id = jdoubleToInt(data.n(2));
        if (!this.joints.containsKey(jboxAny(Integer.valueOf(id)))) {
            return;
        }
        Joint joint = jcast!(Joint)(this.joints.get(jboxAny(Integer.valueOf(id))));
        string property = jstring_substring(type, jlength("Physics2::"));
        joint.getBodyA().setAwake(true);
        joint.getBodyB().setAwake(true);
        if (jstring_startsWith(property, "Enable")) {
            bool enabled = GDPhysicsJoints.enabled(data.p(3));
            if ((jcast!(RevoluteJoint)(joint) !is null)) {
                if (jstring_equals(property, "EnableRevoluteJointLimits")) {
                    (jcast!(RevoluteJoint)(joint)).enableLimit(enabled);
                } else if (jstring_equals(property, "EnableRevoluteJointMotor")) {
                    (jcast!(RevoluteJoint)(joint)).enableMotor(enabled);
                }
            } else if ((jcast!(PrismaticJoint)(joint) !is null)) {
                if (jstring_equals(property, "EnablePrismaticJointLimits")) {
                    (jcast!(PrismaticJoint)(joint)).enableLimit(enabled);
                } else if (jstring_equals(property, "EnablePrismaticJointMotor")) {
                    (jcast!(PrismaticJoint)(joint)).enableMotor(enabled);
                }
            } else if ((jcast!(WheelJoint)(joint) !is null) && jstring_equals(property, "EnableWheelJointMotor")) {
                (jcast!(WheelJoint)(joint)).enableMotor(enabled);
            }
        } else if (jstring_equals(property, "RevoluteJointLimits") && (jcast!(RevoluteJoint)(joint) !is null)) {
            float lower = cast(float) (Math.toRadians(data.n(3)));
            float upper = cast(float) (Math.toRadians(data.n(4)));
            if (lower <= upper) {
                (jcast!(RevoluteJoint)(joint)).setLimits(lower, upper);
            }
        } else if (jstring_equals(property, "PrismaticJointLimits") && (jcast!(PrismaticJoint)(joint) !is null)) {
            float lower = cast(float) (data.n(3)) / this.scale;
            float upper = cast(float) (data.n(4)) / this.scale;
            if (lower <= upper) {
                (jcast!(PrismaticJoint)(joint)).setLimits(lower, upper);
            }
        } else if (this.drives.containsKey(joint)) {
            GDPhysicsWorld.Drive drive = jcast!(GDPhysicsWorld.Drive)(this.drives.get(joint));
            if (jstring_equals(property, "MotorJointOffset")) {
                drive.offset.setXY(cast(float) (data.n(3)) / this.scale, cast(float) (data.n(4)) / this.scale);
            } else {
                float value = cast(float) (data.speedValue(this.jointValue(property, id), 3));
                if (jstring_equals(property, "MotorJointMaxForce") && value >= 0.0f) {
                    drive.force = value;
                } else if (jstring_equals(property, "MotorJointMaxTorque") && value >= 0.0f) {
                    drive.torque = value;
                } else if (jstring_equals(property, "MotorJointCorrectionFactor") && value >= 0.0f && value <= 1.0f) {
                    drive.correction = value;
                } else if (jstring_equals(property, "MotorJointAngularOffset")) {
                    drive.angle_jfield = cast(float) (Math.toRadians(value));
                }
            }
        } else {
            GDPhysicsJointSettings.update(joint, property, data.speedValue(this.jointValue(property, id), 3), this.scale);
        }
    }
    

    private int add(Joint joint)
    {
        int id = ++this.sequence;
        this.joints.put(Integer.valueOf(id), joint);
        joint.getBodyB().setAwake(true);
        return id;
    }
    

    int mouse(GDGameLayer layer, double x, double y, double force, double frequency, double damping)
    {
        MouseJointDef joint = new MouseJointDef();
        joint.bodyA = this.fixed;
        joint.bodyB = this.attach(layer, layer.gdObject.name_jfield).body_;
        joint.target_jfield.set(this.point(x, y));
        joint.maxForce = cast(float) (Math.max(0, force));
        joint.frequencyHz = (frequency > 0.0 ? cast(float) (frequency) : 1);
        joint.dampingRatio = cast(float) (Math.max(0, damping));
        return this.add(this.world.createJoint(joint));
    }
    

    void target(int id, double x, double y)
    {
        if ((jcast!(MouseJoint)((jcast!(Joint)(this.joints.get(jboxAny(Integer.valueOf(id)))))) !is null)) {
            (jcast!(MouseJoint)(this.joints.get(jboxAny(Integer.valueOf(id))))).setTarget(this.point(x, y));
        }
    }
    

    void remove(int id)
    {
        if (this.joints.containsKey(jboxAny(Integer.valueOf(id)))) {
            Joint joint = jcast!(Joint)(this.joints.remove(jboxAny(Integer.valueOf(id))));
            this.drives.remove(joint);
            this.world.destroyJoint(joint);
        }
    }
    

    int pivot(GDGameLayer layer, double x, double y, bool limit, double reference, double lower, double upper, bool motor, double speed, double torque)
    {
        RevoluteJointDef joint = new RevoluteJointDef();
        joint.initialize(this.fixed, this.attach(layer, layer.gdObject.name_jfield).body_, this.point(x, y));
        joint.referenceAngle = cast(float) (Math.toRadians(reference));
        joint.enableLimit = limit;
        joint.lowerAngle = cast(float) (Math.toRadians(lower));
        joint.upperAngle = cast(float) (Math.toRadians(upper));
        joint.enableMotor = motor;
        joint.motorSpeed = cast(float) (Math.toRadians(speed));
        joint.maxMotorTorque = cast(float) (torque);
        return this.add(this.world.createJoint(joint));
    }
    

    double reactionForce(int id)
    {
        if (!this.joints.containsKey(jboxAny(Integer.valueOf(id)))) {
            return 0.0;
        }
        Vec2 force = new Vec2();
        (jcast!(Joint)(this.joints.get(jboxAny(Integer.valueOf(id))))).getReactionForce(60, force);
        return cast(double) (force.length());
    }
    

    private Body body_(GDGameLayer layer)
    {
        return this.attach(layer, layer.gdObject.name_jfield).body_;
    }
    

    bool stationary(GDGameLayer layer)
    {
        return this.body_(layer).getType() is BodyType.STATIC;
    }
    

    void stationaryMode(GDGameLayer layer)
    {
        this.body_(layer).setType(BodyType.STATIC);
    }
    

    void fixedRotation(GDGameLayer layer, bool fixed)
    {
        Body body_ = this.body_(layer);
        if (body_.isFixedRotation() != fixed) {
            if (fixed) {
                body_.setAngularVelocity(0);
            }
            body_.setFixedRotation(fixed);
            body_.setAwake(true);
        }
    }
    

    void resizeCircle(GDGameLayer layer, int diameter)
    {
        GDPhysicsWorld.Entry entry = jcast!(GDPhysicsWorld.Entry)(this.bodies.get(layer));
        if (entry is null || !entry.config.circle) {
            return;
        }
        CircleShape circle = new CircleShape();
        circle.m_p.set(this.point(entry.config.offsetX, entry.config.offsetY));
        circle.m_radius = cast(float) ((Math.max(0.1, cast(double) (diameter) * 0.5) / this.scale));
        entry.config.fixture.shape = circle;
        entry.body_.destroyFixture(entry.body_.getFixtureList());
        entry.body_.createFixture(entry.config.fixture);
        entry.body_.setTransform(this.center(layer.gdObject), entry.body_.getAngle());
    }
    

    double velocity(GDGameLayer layer, bool velocityX)
    {
        Vec2 v = this.body_(layer).getLinearVelocity();
        return cast(double) (((velocityX ? v.x : v.y)) * this.scale);
    }
    

    void velocity(GDGameLayer layer, double x, double y)
    {
        Body body_ = this.body_(layer);
        body_.setLinearVelocity(this.point(x, y));
        body_.setAwake(true);
    }
    

    double damping(GDGameLayer layer)
    {
        return cast(double) (this.body_(layer).getLinearDamping());
    }
    

    void damping(GDGameLayer layer, double value)
    {
        this.body_(layer).setLinearDamping(cast(float) (Math.max(0, value)));
    }
    

    void torque(GDGameLayer layer, double value)
    {
        this.body_(layer).applyTorque(cast(float) (value));
    }
    

    bool dragging(GDGameLayer layer)
    {
        return this.bodies.containsKey(layer) && (jcast!(GDPhysicsWorld.Entry)(this.bodies.get(layer))).dragId > 0;
    }
    

    void release(GDGameLayer layer)
    {
        if (this.dragging(layer)) {
            GDPhysicsWorld.Entry entry = jcast!(GDPhysicsWorld.Entry)(this.bodies.get(layer));
            this.remove(entry.dragId);
            entry.dragId = 0;
        }
    }
    

    void dragButton(GDGameLayer layer, string name)
    {
        if (this.bodies.containsKey(layer)) {
            (jcast!(GDPhysicsWorld.Entry)(this.bodies.get(layer))).config.button = name;
        }
    }
    

    void dragSetting(GDGameLayer layer, string property, double value)
    {
        if (!this.bodies.containsKey(layer)) {
            return;
        }
        GDPhysicsWorld.Config config = (jcast!(GDPhysicsWorld.Entry)(this.bodies.get(layer))).config;
        if (jstring_equals("SetMaxForce", property)) {
            config.force = value;
        }
        if (jstring_equals("SetFrequency", property)) {
            config.frequency = value;
        }
        if (jstring_equals("SetDamping", property)) {
            config.damping = value;
        }
    }
    

    double mass(GDGameLayer layer)
    {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(jbox(layer.gdObject.name_jfield))) {
            return 0.0;
        }
        Body body_ = this.body_(layer);
        body_.setAwake(true);
        return cast(double) (body_.getMass());
    }
    

    double massCenter(GDGameLayer layer, bool horizontal)
    {
        if (!this.bodies.containsKey(layer) && !this.templates.containsKey(jbox(layer.gdObject.name_jfield))) {
            return cast(double) ((horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY()));
        }
        Vec2 center = this.body_(layer).getWorldCenter();
        return cast(double) (((horizontal ? center.x : center.y)) * this.scale);
    }
    

    void impulseToward(GDGameLayer layer, double magnitude, double x, double y, double px, double py)
    {
        Vec2 position = this.body_(layer).getPosition();
        double angle = Math.atan2(y / cast(double) (this.scale) - cast(double) (position.y), x / cast(double) (this.scale) - cast(double) (position.x));
        this.impulseAt(layer, magnitude * Math.cos(angle), magnitude * Math.sin(angle), px, py);
    }
    

    void impulseAt(GDGameLayer layer, double x, double y, double px, double py)
    {
        this.body_(layer).applyLinearImpulse(Vec2.of(cast(float) (x), cast(float) (y)), this.point(px, py));
    }
    

    void forceAt(GDGameLayer layer, double x, double y, double px, double py)
    {
        this.body_(layer).applyForce(Vec2.of(cast(float) (x), cast(float) (y)), this.point(px, py));
    }
    

    void dynamic(GDGameLayer layer)
    {
        this.attach(layer, layer.gdObject.name_jfield).body_.setType(BodyType.DYNAMIC);
    }
    

    void force(GDGameLayer layer, double strength, double x, double y, double px, double py)
    {
        Body body_ = this.attach(layer, layer.gdObject.name_jfield).body_;
        Vec2 direction = this.point(x, y).sub(body_.getPosition());
        if (direction.normalize() > 0.0f) {
            body_.applyForce(direction.mulLocal(cast(float) (strength)), this.point(px, py));
        }
    }
    

    bool touching(GDGameLayer layer, ArrayList others, bool started)
    {
        foreach (GDGameLayer other; jiterableOf!(GDGameLayer)(others)) {
            if (this.touching(layer, other, started)) {
                return true;
            }
        }
        return false;
    }
    

    bool touching(GDGameLayer layer, GDGameLayer other, bool started)
    {
        if (!this.bodies.containsKey(layer)) {
            return false;
        }
        GDPhysicsWorld.Entry entry = jcast!(GDPhysicsWorld.Entry)(this.bodies.get(layer));
        if (!entry.trackingContacts) {
            entry.trackingContacts = true;
            entry.contacts.sample(entry.body_);
        }
        return this.bodies.containsKey(other) && entry.contacts.touching((jcast!(GDPhysicsWorld.Entry)(this.bodies.get(other))).body_, started);
    }
    

    void step(GDInstructionState state, long elapsed)
    {
        this.contactQueries.clear();
        Iterator it = this.bodies.keySet().iterator();
        while (it.hasNext()) {
            GDGameLayer layer = jcast!(GDGameLayer)(it.next());
            GDPhysicsWorld.Entry entry = jcast!(GDPhysicsWorld.Entry)(this.bodies.get(layer));
            if (entry.seen == this.frame && !layer.isDestroyed()) {
                GDObject anyType = layer.gdObject;
                bool moved = (entry.x != anyType.X() || entry.y != anyType.Y()) && state.eventForces.speed(layer) > 0.0;
                if (moved || entry.angle_jfield != anyType.Angle()) {
                    Vec2 position = (moved ? this.center(anyType) : entry.body_.getPosition());
                    entry.body_.setTransform(position, cast(float) (Math.toRadians(anyType.Angle())));
                    entry.body_.setAwake(true);
                }
            }
            if (entry.seen != this.frame || layer.isDestroyed()) {
                Iterator joints = this.joints.values().iterator();
                while (joints.hasNext()) {
                    Joint joint = jcast!(Joint)(joints.next());
                    if (joint.getBodyB() is entry.body_ || joint.getBodyA() is entry.body_) {
                        this.drives.remove(joint);
                        joints.remove();
                    }
                }
                this.world.destroyBody(entry.body_);
                it.remove();
                continue;
            }
            GDPhysicsWorld.Config config = entry.config;
            if (jlength(config.activationName) > 0) {
                bool active = state.enabled(layer, config.activationName);
                if (entry.body_.isActive() != active) {
                    if (active) {
                        entry.body_.setTransform(this.center(layer.gdObject), cast(float) (Math.toRadians(layer.gdObject.Angle())));
                        entry.body_.setAwake(true);
                    }
                    entry.body_.setActive(active);
                }
                if (!active) {
                    if (entry.dragId > 0) {
                        this.remove(entry.dragId);
                        entry.dragId = 0;
                    }
                    entry.contacts.begin(entry.body_);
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
        if (elapsed <= 0L) {
            return;
        }
        if (this.rate == 0.0) {
            this.world.clearForces();
            return;
        }
        float seconds = cast(float) ((Math.min(100, elapsed) * this.rate / 1000));
        foreach (GDPhysicsWorld.Entry entry; jiterableOf!(GDPhysicsWorld.Entry)(this.contactQueries)) {
            entry.contacts.begin(entry.body_);
        }
        int steps = Math.min(60, Math.max(1, jdoubleToInt(Math.ceil(seconds * 60.0f))));
        for (int frameIndex = 0; frameIndex < steps; frameIndex++) {
            if (!this.drives.isEmpty()) {
                foreach (Joint joint; jiterableOf!(Joint)(this.drives.keySet())) {
                    (jcast!(GDPhysicsWorld.Drive)(this.drives.get(joint))).step(joint, seconds / cast(float) (steps));
                }
            }
            if (seconds > 0.0f) {
                this.inverseStep = cast(float) (steps) / seconds;
            }
            this.pool.step(this.world, seconds / cast(float) (steps), 8, 4);
            foreach (GDPhysicsWorld.Entry entry; jiterableOf!(GDPhysicsWorld.Entry)(this.contactQueries)) {
                entry.contacts.sample(entry.body_);
            }
        }
        this.world.clearForces();
        foreach (GDGameLayer layer; jiterableOf!(GDGameLayer)(this.bodies.keySet())) {
            GDPhysicsWorld.Entry entry = jcast!(GDPhysicsWorld.Entry)(this.bodies.get(layer));
            if (!entry.body_.isActive() || entry.body_.getType() is BodyType.STATIC) {
                continue;
            }
            GDObject anyType = layer.gdObject;
            Vec2 position = entry.body_.getPosition();
            entry.x = Math.round(position.x * this.scale - cast(float) (anyType.width_jfield) * 0.5f);
            entry.y = Math.round(position.y * this.scale - cast(float) (anyType.height_jfield) * 0.5f);
            entry.angle_jfield = jprim!(short)(Math.round(Math.toDegrees(entry.body_.getAngle()) % 360.0));
            layer.setPosition(entry.x, entry.y, layer.getZP());
            if (entry.angle_jfield != anyType.Angle()) {
                anyType.setAngle(entry.angle_jfield, layer);
            }
            layer.updateGDObject(elapsed);
            entry.angle_jfield = anyType.Angle();
        }
        foreach (string camera; jiterableOf!(string)(this.cameraTargets.keySet())) {
            GDGameLayer target = jcast!(GDGameLayer)(this.cameraTargets.get(jbox(camera)));
            if (this.bodies.containsKey(target) && !target.isDestroyed()) {
                GDObject focus = target.gdObject;
                GDUtil util = GDUtil.getInstance();
                state.centerWorldView(camera, focus.X() + focus.width_jfield / 2 - util.SceneWindowWidth() / 2, focus.Y() + focus.height_jfield / 2 - util.SceneWindowHeight() / 2);
            }
        }
        this.cameraTargets.clear();
    }

    static final class Config : JObjectBase
    {
        string activationName = ""; alias activationName_jfield = activationName;
        BodyDef body_; alias body__jfield = body_;
        FixtureDef fixture; alias fixture_jfield = fixture;
        HashMap anchors; alias anchors_jfield = anchors;
        bool circle; alias circle_jfield = circle;
        double width = 0; alias width_jfield = width;
        double height = 0; alias height_jfield = height;
        double offsetX = 0; alias offsetX_jfield = offsetX;
        double offsetY = 0; alias offsetY_jfield = offsetY;
        bool draggable; alias draggable_jfield = draggable;
        string button = "Left"; alias button_jfield = button;
        double force = 0; alias force_jfield = force;
        double frequency = 0; alias frequency_jfield = frequency;
        double damping = 0; alias damping_jfield = damping;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Config()
    {
        this.body_ = new BodyDef();
        this.fixture = new FixtureDef();
        this.anchors = new HashMap();
    }

    this()
    {
        this.jfields_Config();
    }
    }

    static final class Entry : JObjectBase
    {
        Body body_; alias body__jfield = body_;
        GDPhysicsWorld.Config config; alias config_jfield = config;
        int x; alias x_jfield = x;
        int y; alias y_jfield = y;
        short angle; alias angle_jfield = angle;
        int seen; alias seen_jfield = seen;
        int dragId; alias dragId_jfield = dragId;
        int dragPointer; alias dragPointer_jfield = dragPointer;
        bool trackingContacts; alias trackingContacts_jfield = trackingContacts;
        GDPhysicsContacts contacts; alias contacts_jfield = contacts;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Entry()
    {
        this.dragPointer = GDInstructionState.NO_PHYSICS_POINTER;
        this.contacts = new GDPhysicsContacts();
    }
        

        this(Body body_, GDPhysicsWorld.Config config, GDObject anyType)
        {
            this.jfields_Entry();
            this.body_ = body_;
            this.config = config;
            this.x = anyType.X();
            this.y = anyType.Y();
            this.angle_jfield = anyType.Angle();
        }
    }

    //collision filtering, while a bounded impulse follows the requested relative pose.
    static final class Drive : JObjectBase
    {
        Vec2 offset; alias offset_jfield = offset;
        float angle = 0; alias angle_jfield = angle;
        float force = 0; alias force_jfield = force;
        float torque = 0; alias torque_jfield = torque;
        float correction = 0; alias correction_jfield = correction;
        

        this(GDInstruction data, float scale)
        {
            this.offset = Vec2.of(cast(float) (data.n(3)) / scale, cast(float) (data.n(4)) / scale);
            this.angle_jfield = cast(float) (Math.toRadians(data.n(5)));
            this.force = cast(float) (Math.max(0, data.n(6)));
            this.torque = cast(float) (Math.max(0, data.n(7)));
            this.correction = (jlength(data.p(8)) == 0 ? 0.300000011920928955078125f : cast(float) (Math.max(0, Math.min(1, data.n(8)))));
        }
        

        void step(Joint joint, float dt)
        {
            Body a = joint.getBodyA();
            Body b = joint.getBodyB();
            Vec2 target = a.getWorldPoint(this.offset);
            Vec2 error = target.sub(b.getPosition());
            Vec2 desired = error.mulLocal(this.correction / dt).addLocal(a.getLinearVelocityFromWorldPoint(target)).subLocal(b.getLinearVelocity());
            float speed = desired.normalize();
            float arm = Vec2.cross(target.sub(a.getWorldCenter()), desired);
            float inverse = a.m_invMass + b.m_invMass + arm * arm * a.m_invI;
            if (inverse > 0.0f && speed > 0.0f) {
                Vec2 impulse = desired.mulLocal(Math.min(this.force * dt, speed / inverse));
                b.applyLinearImpulse(impulse, b.getWorldCenter());
                a.applyLinearImpulse(impulse.negate(), target);
            }
            float angularInverse = a.m_invI + b.m_invI;
            if (angularInverse > 0.0f) {
                float delta = a.getAngle() + this.angle_jfield - b.getAngle();
                float required = (delta * this.correction / dt + a.getAngularVelocity() - b.getAngularVelocity()) / angularInverse;
                float impulse = Math.max(-this.torque * dt, Math.min(this.torque * dt, required));
                b.applyAngularImpulse(impulse);
                a.applyAngularImpulse(-impulse);
            }
        }
    }
}

