// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// One Box2D world per active scene. Only layouts with Physics2 request this class. 
class GDPhysicsWorld : JObjectBase
{
    GDPhysicsPool@ pool_GDPhysicsWorld;
    World@ world_GDPhysicsWorld;
    Body@ fixed_GDPhysicsWorld;
    IdentityHashMap@ bodies_GDPhysicsWorld;
    ArrayList@ contactQueries_GDPhysicsWorld;
    HashMap@ joints_GDPhysicsWorld;
    HashMap@ cameraTargets_GDPhysicsWorld;
    HashMap@ templates_GDPhysicsWorld;
    int sequence_GDPhysicsWorld;
    float scale_GDPhysicsWorld;
    double rate_GDPhysicsWorld;
    int frame_GDPhysicsWorld;
    IdentityHashMap@ drives_GDPhysicsWorld;
    float inverseStep_GDPhysicsWorld;

    // Java field initializers run after the super constructor
    void jfields_GDPhysicsWorld()
    {
    @this.pool_GDPhysicsWorld = GDPhysicsPool().jinit_GDPhysicsPool();
    @this.world_GDPhysicsWorld = World::withPool(Vec2::of(0, 9.8f), this.pool_GDPhysicsWorld);
    @this.fixed_GDPhysicsWorld = this.world_GDPhysicsWorld.createBody(BodyDef().jinit_BodyDef());
    @this.bodies_GDPhysicsWorld = IdentityHashMap().jinit_IdentityHashMap();
    @this.contactQueries_GDPhysicsWorld = ArrayList().jinit_ArrayList();
    @this.joints_GDPhysicsWorld = HashMap().jinit_HashMap();
    @this.cameraTargets_GDPhysicsWorld = HashMap().jinit_HashMap();
    @this.templates_GDPhysicsWorld = HashMap().jinit_HashMap();
    
    this.scale_GDPhysicsWorld = 100.0f;
    this.rate_GDPhysicsWorld = 1.0;
    
    @this.drives_GDPhysicsWorld = IdentityHashMap().jinit_IdentityHashMap();
    this.inverseStep_GDPhysicsWorld = 60.0f;
    }

    GDPhysicsWorld@ jinit_GDPhysicsWorld()
    {
        this.jfields_GDPhysicsWorld();
        return this;
    }
    

    void followCamera(string name, GDGameLayer@ layer)
    {
        this.cameraTargets_GDPhysicsWorld.put(jbox(name), layer);
    }
    

    double timeScale()
    {
        return this.rate_GDPhysicsWorld;
    }
    

    void timeScale(double rate)
    {
        if (0.0 <= rate) {
            this.rate_GDPhysicsWorld = rate;
        }
    }
    

    void gravity(double x, double y)
    {
        this.world_GDPhysicsWorld.setGravity(Vec2::of(float(x), float(y)));
        { Iterator@ jeach0 = this.bodies_GDPhysicsWorld.values().iterator(); while (jeach0.hasNext()) {
            GDPhysicsWorld_Entry@ entry = cast<GDPhysicsWorld_Entry>(jeach0.next());
            entry.body.setAwake(true);
        } }
    }
    

    bool ready()
    {
        return this.frame_GDPhysicsWorld > 0;
    }
    

    void restorePlacement(GDGameLayer@ layer)
    {
        if (!this.bodies_GDPhysicsWorld.containsKey(layer)) {
            return;
        }
        GDPhysicsWorld_Entry@ entry = cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(layer));
        GDObject@ anyType = layer.gdObject;
        entry.x = anyType.X();
        entry.y = anyType.Y();
        entry.angle = anyType.Angle();
        auto jo1 = this.center(anyType); entry.body.setTransform(jo1, float(Math::toRadians(entry.angle)));
        entry.body.setLinearVelocity(Vec2().jinit_Vec2());
        entry.body.setAngularVelocity(0);
        entry.body.setAwake(true);
    }
    

    void begin(double scale, double gravityX, double gravityY)
    {
        this.cameraTargets_GDPhysicsWorld.clear();
        if (this.frame_GDPhysicsWorld == 0) {
            this.scale_GDPhysicsWorld = (0.0 < scale ? float(scale) : 100);
            this.world_GDPhysicsWorld.setGravity(Vec2::of(float(gravityX), float(gravityY)));
            this.world_GDPhysicsWorld.setAutoClearForces(false);
        }
        this.frame_GDPhysicsWorld++;
    }
    

    void bind(BasicArrayList@ layers, string name, string bodyType, string shape, double width, double height, double offsetX, double offsetY, double density, double friction, double restitution, double gravityScale, double linearDamping, double angularDamping, bool fixedRotation, bool bullet, bool canSleep, int category, int mask, bool draggable, string button, double force, double frequency, double damping)
    {
        if (!this.templates_GDPhysicsWorld.containsKey(jbox(name))) {
            GDPhysicsWorld_Config@ config = GDPhysicsWorld_Config().jinit_GDPhysicsWorld_Config();
            @config.body.type = (("Static" == bodyType) ? BodyType::STATIC : (("Kinematic" == bodyType) ? BodyType::KINEMATIC : BodyType::DYNAMIC));
            config.body.bullet = bullet;
            config.body.fixedRotation = fixedRotation;
            config.body.allowSleep = canSleep;
            config.body.gravityScale = float(gravityScale);
            config.body.linearDamping = float(linearDamping);
            config.body.angularDamping = float(angularDamping);
            config.fixture.filter.categoryBits = category;
            config.fixture.filter.maskBits = mask;
            config.fixture.density = float(Math::max(0, density));
            config.fixture.friction = float(Math::max(0, friction));
            config.fixture.restitution = float(Math::max(0, restitution));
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
            this.templates_GDPhysicsWorld.put(jbox(name), config);
        }
        for (int i = 0; i < layers.size(); i++) {
            GDGameLayer@ layer = cast<GDGameLayer>(layers.get(i));
            if (layer.isDestroyed()) {
                continue;
            }
            GDPhysicsWorld_Entry@ entry = this.attach(layer, name);
            GDObject@ anyType = layer.gdObject;
            entry.seen = this.frame_GDPhysicsWorld;
            if (entry.x != anyType.X() || entry.y != anyType.Y() || entry.angle != anyType.Angle()) {
                auto jo2 = this.center(anyType); entry.body.setTransform(jo2, float(Math::toRadians(anyType.Angle())));
                entry.body.setAwake(true);
            }
        }
    }
    

    void configureActivation(string anyType, string behavior)
    {
        (cast<GDPhysicsWorld_Config>(this.templates_GDPhysicsWorld.get(jbox(anyType)))).activationName = behavior;
    }
    

    void anchor(string anyType, string point, double x, double y)
    {
        if (this.frame_GDPhysicsWorld == 1) {
            (cast<GDPhysicsWorld_Config>(this.templates_GDPhysicsWorld.get(jbox(anyType)))).anchors.put(jbox(point), Vec2::of(float(x), float(y)));
        }
    }
    

    bool hasAnchor(GDGameLayer@ layer, string name)
    {
        return this.bodies_GDPhysicsWorld.containsKey(layer) && ((cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(layer))).config.anchors.containsKey(jbox(name)) || String::equalsIgnoreCase("Centre", name) || String::equalsIgnoreCase("Center", name));
    }
    

    double anchorValue(GDGameLayer@ layer, string name, bool horizontal)
    {
        GDPhysicsWorld_Entry@ entry = cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(layer));
        GDObject@ anyType = layer.gdObject;
        if (!entry.config.anchors.containsKey(jbox(name))) {
            return double((horizontal ? anyType.CenterX() : anyType.CenterY()));
        }
        Vec2@ point = cast<Vec2>(entry.config.anchors.get(jbox(name)));
        auto jo3 = point.x * Math::abs(anyType.scaleX) - double(anyType.width) * 0.5; Vec2@ local = this.point(jo3, point.y * Math::abs(anyType.scaleY) - double(anyType.height) * 0.5);
        Vec2@ worldPoint = entry.body.getWorldPoint(local);
        return double(this.scale_GDPhysicsWorld * ((horizontal ? worldPoint.x : worldPoint.y)));
    }
    

    Vec2@ point(double x, double y)
    {
        return Vec2::of(float(((double(this.scale_GDPhysicsWorld) == 0 ? jdiv(double(this.scale_GDPhysicsWorld), x) : x / double(this.scale_GDPhysicsWorld)))), float(((double(this.scale_GDPhysicsWorld) == 0 ? jdiv(double(this.scale_GDPhysicsWorld), y) : y / double(this.scale_GDPhysicsWorld)))));
    }
    

    Vec2@ center(GDObject@ anyType)
    {
        return this.point(double(anyType.X()) + double(anyType.width) * 0.5, double(anyType.Y()) + double(anyType.height) * 0.5);
    }
    

    GDPhysicsWorld_Entry@ attach(GDGameLayer@ layer, string name)
    {
        if (this.bodies_GDPhysicsWorld.containsKey(layer)) {
            return (cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(layer)));
        }
        GDPhysicsWorld_Config@ config = cast<GDPhysicsWorld_Config>(this.templates_GDPhysicsWorld.get(jbox(name)));
        if (config is null) {
            jthrow(IllegalStateException().jinit_IllegalStateException("Missing Physics2 definition " + name));
        }
        GDObject@ anyType = layer.gdObject;
        config.body.position.set(this.center(anyType));
        config.body.angle = float(Math::toRadians(anyType.Angle()));
        Body@ body = this.world_GDPhysicsWorld.createBody(config.body);
        if (config.circle) {
            CircleShape@ circle = CircleShape().jinit_CircleShape();
            circle.m_p.set(this.point(config.offsetX, config.offsetY));
            double radius = (0 < config.width ? config.width : double((anyType.width + anyType.height)) * 0.25);
            circle.m_radius = float(((this.scale_GDPhysicsWorld == 0 ? jdiv(this.scale_GDPhysicsWorld, Math::max(0.1, radius)) : Math::max(0.1, radius) / this.scale_GDPhysicsWorld)));
            @config.fixture.shape = circle;
        } else {
            PolygonShape@ rectangle = PolygonShape().jinit_PolygonShape();
            double w = (0 < config.width ? config.width : anyType.width);
            double h = (0 < config.height ? config.height : anyType.height);
            auto jo4 = float(((this.scale_GDPhysicsWorld == 0 ? jdiv(this.scale_GDPhysicsWorld, Math::max(0.1, w) * 0.5) : Math::max(0.1, w) * 0.5 / this.scale_GDPhysicsWorld))); auto jo5 = float(((this.scale_GDPhysicsWorld == 0 ? jdiv(this.scale_GDPhysicsWorld, Math::max(0.1, h) * 0.5) : Math::max(0.1, h) * 0.5 / this.scale_GDPhysicsWorld))); rectangle.setAsOrientedBox(jo4, jo5, this.point(config.offsetX, config.offsetY), 0);
            @config.fixture.shape = rectangle;
        }
        body.createFixture(config.fixture);
        GDPhysicsWorld_Entry@ entry = GDPhysicsWorld_Entry().jinit_GDPhysicsWorld_Entry(body, config, anyType);
        entry.seen = this.frame_GDPhysicsWorld;
        this.bodies_GDPhysicsWorld.put(layer, entry);
        return entry;
    }
    

    int connect(string type, GDGameLayer@ first, GDGameLayer@ second, GDInstruction@ data)
    {
        if (first is second) {
            return 0;
        }
        Body@ a = this.body(first);
        Body@ b = this.body(second);
        if ((type == "Physics2::AddMotorJoint")) {
            FrictionJointDef@ link = FrictionJointDef().jinit_FrictionJointDef();
            @link.bodyA = a;
            @link.bodyB = b;
            link.collideConnected = GDPhysicsJoints::enabled(data.p(9));
            GDPhysicsWorld_Drive@ drive = GDPhysicsWorld_Drive().jinit_GDPhysicsWorld_Drive(data, this.scale_GDPhysicsWorld);
            Joint@ handle = this.world_GDPhysicsWorld.createJoint(link);
            this.drives_GDPhysicsWorld.put(handle, drive);
            return this.add(handle);
        }
        return this.add(this.world_GDPhysicsWorld.createJoint(GDPhysicsJoints::create(type, a, b, data, this.scale_GDPhysicsWorld)));
    }
    

    int gear(GDInstruction@ data)
    {
        Joint@ first = cast<Joint>(this.joints_GDPhysicsWorld.get(Integer::valueOf(int(jdoubleToInt(data.n(2))))));
        Joint@ second = cast<Joint>(this.joints_GDPhysicsWorld.get(Integer::valueOf(int(jdoubleToInt(data.n(3))))));
        if (first is second || !((cast<RevoluteJoint>(first) !is null) || (cast<PrismaticJoint>(first) !is null)) || !((cast<RevoluteJoint>(second) !is null) || (cast<PrismaticJoint>(second) !is null))) {
            return 0;
        }
        GearJointDef@ gear = GearJointDef().jinit_GearJointDef();
        @gear.joint1 = first;
        @gear.joint2 = second;
        @gear.bodyA = first.getBodyB();
        @gear.bodyB = second.getBodyB();
        gear.ratio = (int(data.p(4).length()) == 0 ? 1 : float(data.n(4)));
        gear.collideConnected = GDPhysicsJoints::enabled(data.p(5));
        return this.add(this.world_GDPhysicsWorld.createJoint(gear));
    }
    

    bool sleeping(GDGameLayer@ layer)
    {
        return this.bodies_GDPhysicsWorld.containsKey(layer) && !this.body(layer).isAwake();
    }
    

    bool firstJointBody(GDGameLayer@ layer, int id)
    {
        return this.joints_GDPhysicsWorld.containsKey(Integer::valueOf(id)) && this.bodies_GDPhysicsWorld.containsKey(layer) && (cast<Joint>(this.joints_GDPhysicsWorld.get(Integer::valueOf(id)))).getBodyA() is this.body(layer);
    }
    

    void changeGravityY(GDInstruction@ data)
    {
        auto jo8 = this.world_GDPhysicsWorld.getGravity().x; this.gravity(jo8, data.speedValue(this.world_GDPhysicsWorld.getGravity().y, 2));
    }
    

    double jointValue(string property, int id)
    {
        Joint@ joint = cast<Joint>(this.joints_GDPhysicsWorld.get(Integer::valueOf(id)));
        if (this.drives_GDPhysicsWorld.containsKey(joint)) {
            GDPhysicsWorld_Drive@ drive = cast<GDPhysicsWorld_Drive>(this.drives_GDPhysicsWorld.get(joint));
            if (("MotorJointOffsetX" == property)) {
                return drive.offset.x * this.scale_GDPhysicsWorld;
            }
            if (("MotorJointOffsetY" == property)) {
                return drive.offset.y * this.scale_GDPhysicsWorld;
            }
            if (("MotorJointAngularOffset" == property)) {
                return Math::toDegrees(drive.angle);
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
        return GDPhysicsJointSettings::read(this.joints_GDPhysicsWorld, joint, property, this.scale_GDPhysicsWorld, this.inverseStep_GDPhysicsWorld);
    }
    

    void adjustJoint(string type, GDInstruction@ data)
    {
        int id = int(jdoubleToInt(data.n(2)));
        if (!this.joints_GDPhysicsWorld.containsKey(Integer::valueOf(id))) {
            return;
        }
        Joint@ joint = cast<Joint>(this.joints_GDPhysicsWorld.get(Integer::valueOf(id)));
        string property = String::substring(type, int("Physics2::".length()));
        joint.getBodyA().setAwake(true);
        joint.getBodyB().setAwake(true);
        if (String::startsWith(property, "Enable")) {
            bool enabled = GDPhysicsJoints::enabled(data.p(3));
            if ((cast<RevoluteJoint>(joint) !is null)) {
                if ((property == "EnableRevoluteJointLimits")) {
                    (cast<RevoluteJoint>(joint)).enableLimit(enabled);
                } else if ((property == "EnableRevoluteJointMotor")) {
                    (cast<RevoluteJoint>(joint)).enableMotor(enabled);
                }
            } else if ((cast<PrismaticJoint>(joint) !is null)) {
                if ((property == "EnablePrismaticJointLimits")) {
                    (cast<PrismaticJoint>(joint)).enableLimit(enabled);
                } else if ((property == "EnablePrismaticJointMotor")) {
                    (cast<PrismaticJoint>(joint)).enableMotor(enabled);
                }
            } else if ((cast<WheelJoint>(joint) !is null) && (property == "EnableWheelJointMotor")) {
                (cast<WheelJoint>(joint)).enableMotor(enabled);
            }
        } else if ((property == "RevoluteJointLimits") && (cast<RevoluteJoint>(joint) !is null)) {
            float lower = float(Math::toRadians(data.n(3)));
            float upper = float(Math::toRadians(data.n(4)));
            if (lower <= upper) {
                (cast<RevoluteJoint>(joint)).setLimits(lower, upper);
            }
        } else if ((property == "PrismaticJointLimits") && (cast<PrismaticJoint>(joint) !is null)) {
            float lower = (this.scale_GDPhysicsWorld == 0 ? jdiv(this.scale_GDPhysicsWorld, float(data.n(3))) : float(data.n(3)) / this.scale_GDPhysicsWorld);
            float upper = (this.scale_GDPhysicsWorld == 0 ? jdiv(this.scale_GDPhysicsWorld, float(data.n(4))) : float(data.n(4)) / this.scale_GDPhysicsWorld);
            if (lower <= upper) {
                (cast<PrismaticJoint>(joint)).setLimits(lower, upper);
            }
        } else if (this.drives_GDPhysicsWorld.containsKey(joint)) {
            GDPhysicsWorld_Drive@ drive = cast<GDPhysicsWorld_Drive>(this.drives_GDPhysicsWorld.get(joint));
            if ((property == "MotorJointOffset")) {
                auto jo9 = drive.offset; auto jo10 = (this.scale_GDPhysicsWorld == 0 ? jdiv(this.scale_GDPhysicsWorld, float(data.n(3))) : float(data.n(3)) / this.scale_GDPhysicsWorld); jo9.setXY(jo10, (this.scale_GDPhysicsWorld == 0 ? jdiv(this.scale_GDPhysicsWorld, float(data.n(4))) : float(data.n(4)) / this.scale_GDPhysicsWorld));
            } else {
                float value = float(data.speedValue(this.jointValue(property, id), 3));
                if ((property == "MotorJointMaxForce") && 0.0f <= value) {
                    drive.force = value;
                } else if ((property == "MotorJointMaxTorque") && 0.0f <= value) {
                    drive.torque = value;
                } else if ((property == "MotorJointCorrectionFactor") && 0.0f <= value && value <= 1.0f) {
                    drive.correction = value;
                } else if ((property == "MotorJointAngularOffset")) {
                    drive.angle = float(Math::toRadians(value));
                }
            }
        } else {
            GDPhysicsJointSettings::update(joint, property, data.speedValue(this.jointValue(property, id), 3), this.scale_GDPhysicsWorld);
        }
    }
    

    int add(Joint@ joint)
    {
        int id = ++this.sequence_GDPhysicsWorld;
        this.joints_GDPhysicsWorld.put(Integer::valueOf(id), joint);
        joint.getBodyB().setAwake(true);
        return id;
    }
    

    int mouse(GDGameLayer@ layer, double x, double y, double force, double frequency, double damping)
    {
        MouseJointDef@ joint = MouseJointDef().jinit_MouseJointDef();
        @joint.bodyA = this.fixed_GDPhysicsWorld;
        @joint.bodyB = this.attach(layer, layer.gdObject.name).body;
        joint.target.set(this.point(x, y));
        joint.maxForce = float(Math::max(0, force));
        joint.frequencyHz = (0.0 < frequency ? float(frequency) : 1);
        joint.dampingRatio = float(Math::max(0, damping));
        return this.add(this.world_GDPhysicsWorld.createJoint(joint));
    }
    

    void target(int id, double x, double y)
    {
        if ((cast<MouseJoint>((cast<Joint>(this.joints_GDPhysicsWorld.get(Integer::valueOf(id))))) !is null)) {
            auto jo11 = (cast<MouseJoint>(this.joints_GDPhysicsWorld.get(Integer::valueOf(id)))); jo11.setTarget(this.point(x, y));
        }
    }
    

    void remove(int id)
    {
        if (this.joints_GDPhysicsWorld.containsKey(Integer::valueOf(id))) {
            Joint@ joint = cast<Joint>(this.joints_GDPhysicsWorld.remove(Integer::valueOf(id)));
            this.drives_GDPhysicsWorld.remove(joint);
            this.world_GDPhysicsWorld.destroyJoint(joint);
        }
    }
    

    int pivot(GDGameLayer@ layer, double x, double y, bool limit, double reference, double lower, double upper, bool motor, double speed, double torque)
    {
        RevoluteJointDef@ joint = RevoluteJointDef().jinit_RevoluteJointDef();
        auto jo12 = this.attach(layer, layer.gdObject.name).body; joint.initialize(this.fixed_GDPhysicsWorld, jo12, this.point(x, y));
        joint.referenceAngle = float(Math::toRadians(reference));
        joint.enableLimit = limit;
        joint.lowerAngle = float(Math::toRadians(lower));
        joint.upperAngle = float(Math::toRadians(upper));
        joint.enableMotor = motor;
        joint.motorSpeed = float(Math::toRadians(speed));
        joint.maxMotorTorque = float(torque);
        return this.add(this.world_GDPhysicsWorld.createJoint(joint));
    }
    

    double reactionForce(int id)
    {
        if (!this.joints_GDPhysicsWorld.containsKey(Integer::valueOf(id))) {
            return 0.0;
        }
        Vec2@ force = Vec2().jinit_Vec2();
        (cast<Joint>(this.joints_GDPhysicsWorld.get(Integer::valueOf(id)))).getReactionForce(60, force);
        return double(force.length());
    }
    

    Body@ body(GDGameLayer@ layer)
    {
        return this.attach(layer, layer.gdObject.name).body;
    }
    

    bool stationary(GDGameLayer@ layer)
    {
        return this.body(layer).getType() is BodyType::STATIC;
    }
    

    void stationaryMode(GDGameLayer@ layer)
    {
        this.body(layer).setType(BodyType::STATIC);
    }
    

    void fixedRotation(GDGameLayer@ layer, bool fixed)
    {
        Body@ body = this.body(layer);
        if (body.isFixedRotation() != fixed) {
            if (fixed) {
                body.setAngularVelocity(0);
            }
            body.setFixedRotation(fixed);
            body.setAwake(true);
        }
    }
    

    void resizeCircle(GDGameLayer@ layer, int diameter)
    {
        GDPhysicsWorld_Entry@ entry = cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(layer));
        if (entry is null || !entry.config.circle) {
            return;
        }
        CircleShape@ circle = CircleShape().jinit_CircleShape();
        circle.m_p.set(this.point(entry.config.offsetX, entry.config.offsetY));
        circle.m_radius = float(((this.scale_GDPhysicsWorld == 0 ? jdiv(this.scale_GDPhysicsWorld, Math::max(0.1, double(diameter) * 0.5)) : Math::max(0.1, double(diameter) * 0.5) / this.scale_GDPhysicsWorld)));
        @entry.config.fixture.shape = circle;
        entry.body.destroyFixture(entry.body.getFixtureList());
        entry.body.createFixture(entry.config.fixture);
        entry.body.setTransform(this.center(layer.gdObject), entry.body.getAngle());
    }
    

    double velocity(GDGameLayer@ layer, bool velocityX)
    {
        Vec2@ v = this.body(layer).getLinearVelocity();
        return double(((velocityX ? v.x : v.y)) * this.scale_GDPhysicsWorld);
    }
    

    void velocity(GDGameLayer@ layer, double x, double y)
    {
        Body@ body = this.body(layer);
        body.setLinearVelocity(this.point(x, y));
        body.setAwake(true);
    }
    

    double damping(GDGameLayer@ layer)
    {
        return double(this.body(layer).getLinearDamping());
    }
    

    void damping(GDGameLayer@ layer, double value)
    {
        auto jo13 = this.body(layer); jo13.setLinearDamping(float(Math::max(0, value)));
    }
    

    void torque(GDGameLayer@ layer, double value)
    {
        this.body(layer).applyTorque(float(value));
    }
    

    bool dragging(GDGameLayer@ layer)
    {
        return this.bodies_GDPhysicsWorld.containsKey(layer) && (cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(layer))).dragId > 0;
    }
    

    void release(GDGameLayer@ layer)
    {
        if (this.dragging(layer)) {
            GDPhysicsWorld_Entry@ entry = cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(layer));
            this.remove(entry.dragId);
            entry.dragId = 0;
        }
    }
    

    void dragButton(GDGameLayer@ layer, string name)
    {
        if (this.bodies_GDPhysicsWorld.containsKey(layer)) {
            (cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(layer))).config.button = name;
        }
    }
    

    void dragSetting(GDGameLayer@ layer, string property, double value)
    {
        if (!this.bodies_GDPhysicsWorld.containsKey(layer)) {
            return;
        }
        GDPhysicsWorld_Config@ config = (cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(layer))).config;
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
    

    double mass(GDGameLayer@ layer)
    {
        if (!this.bodies_GDPhysicsWorld.containsKey(layer) && !this.templates_GDPhysicsWorld.containsKey(jbox(layer.gdObject.name))) {
            return 0.0;
        }
        Body@ body = this.body(layer);
        body.setAwake(true);
        return double(body.getMass());
    }
    

    double massCenter(GDGameLayer@ layer, bool horizontal)
    {
        if (!this.bodies_GDPhysicsWorld.containsKey(layer) && !this.templates_GDPhysicsWorld.containsKey(jbox(layer.gdObject.name))) {
            return double((horizontal ? layer.gdObject.CenterX() : layer.gdObject.CenterY()));
        }
        Vec2@ center = this.body(layer).getWorldCenter();
        return double(((horizontal ? center.x : center.y)) * this.scale_GDPhysicsWorld);
    }
    

    void impulseToward(GDGameLayer@ layer, double magnitude, double x, double y, double px, double py)
    {
        Vec2@ position = this.body(layer).getPosition();
        double angle = Math::atan2((double(this.scale_GDPhysicsWorld) == 0 ? jdiv(double(this.scale_GDPhysicsWorld), y) : y / double(this.scale_GDPhysicsWorld)) - double(position.y), (double(this.scale_GDPhysicsWorld) == 0 ? jdiv(double(this.scale_GDPhysicsWorld), x) : x / double(this.scale_GDPhysicsWorld)) - double(position.x));
        auto jo14 = magnitude * Math::cos(angle); this.impulseAt(layer, jo14, magnitude * Math::sin(angle), px, py);
    }
    

    void impulseAt(GDGameLayer@ layer, double x, double y, double px, double py)
    {
        auto jo15 = this.body(layer); auto jo16 = Vec2::of(float(x), float(y)); jo15.applyLinearImpulse(jo16, this.point(px, py));
    }
    

    void forceAt(GDGameLayer@ layer, double x, double y, double px, double py)
    {
        auto jo17 = this.body(layer); auto jo18 = Vec2::of(float(x), float(y)); jo17.applyForce(jo18, this.point(px, py));
    }
    

    void dynamic(GDGameLayer@ layer)
    {
        this.attach(layer, layer.gdObject.name).body.setType(BodyType::DYNAMIC);
    }
    

    void force(GDGameLayer@ layer, double strength, double x, double y, double px, double py)
    {
        Body@ body = this.attach(layer, layer.gdObject.name).body;
        Vec2@ direction = this.point(x, y).sub(body.getPosition());
        if (0.0f < direction.normalize()) {
            auto jo19 = direction.mulLocal(float(strength)); body.applyForce(jo19, this.point(px, py));
        }
    }
    

    bool touching(GDGameLayer@ layer, ArrayList@ others, bool started)
    {
        { Iterator@ jeach1 = others.iterator(); while (jeach1.hasNext()) {
            GDGameLayer@ other = cast<GDGameLayer>(jeach1.next());
            if (this.touching(layer, other, started)) {
                return true;
            }
        } }
        return false;
    }
    

    bool touching(GDGameLayer@ layer, GDGameLayer@ other, bool started)
    {
        if (!this.bodies_GDPhysicsWorld.containsKey(layer)) {
            return false;
        }
        GDPhysicsWorld_Entry@ entry = cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(layer));
        if (!entry.trackingContacts) {
            entry.trackingContacts = true;
            entry.contacts.sample(entry.body);
        }
        return this.bodies_GDPhysicsWorld.containsKey(other) && entry.contacts.touching((cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(other))).body, started);
    }
    

    void step(GDInstructionState@ state, int64 elapsed)
    {
        this.contactQueries_GDPhysicsWorld.clear();
        Iterator@ it = this.bodies_GDPhysicsWorld.keySet().iterator();
        while (it.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(it.next());
            GDPhysicsWorld_Entry@ entry = cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(layer));
            if (entry.seen == this.frame_GDPhysicsWorld && !layer.isDestroyed()) {
                GDObject@ anyType = layer.gdObject;
                bool moved = (entry.x != anyType.X() || entry.y != anyType.Y()) && 0.0 < state.eventForces.speed(layer);
                if (moved || entry.angle != anyType.Angle()) {
                    Vec2@ position = (moved ? this.center(anyType) : entry.body.getPosition());
                    entry.body.setTransform(position, float(Math::toRadians(anyType.Angle())));
                    entry.body.setAwake(true);
                }
            }
            if (entry.seen != this.frame_GDPhysicsWorld || layer.isDestroyed()) {
                Iterator@ joints = this.joints_GDPhysicsWorld.values().iterator();
                while (joints.hasNext()) {
                    Joint@ joint = cast<Joint>(joints.next());
                    if (joint.getBodyB() is entry.body || joint.getBodyA() is entry.body) {
                        this.drives_GDPhysicsWorld.remove(joint);
                        joints.remove();
                    }
                }
                this.world_GDPhysicsWorld.destroyBody(entry.body);
                it.remove();
                continue;
            }
            GDPhysicsWorld_Config@ config = entry.config;
            if (int(config.activationName.length()) > 0) {
                bool active = state.enabled(layer, config.activationName);
                if (entry.body.isActive() != active) {
                    if (active) {
                        auto jo20 = this.center(layer.gdObject); entry.body.setTransform(jo20, float(Math::toRadians(layer.gdObject.Angle())));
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
                this.contactQueries_GDPhysicsWorld.add(entry);
            }
            if (!config.draggable) {
                continue;
            }
            if (entry.dragId == 0 && state.touchStarted && state.pointerDown(config.button)) {
                entry.dragPointer = state.physicsPress(layer);
                if (entry.dragPointer != GDInstructionState::NO_PHYSICS_POINTER) {
                    auto jo21 = state.physicsPointer(layer, entry.dragPointer, true, true); entry.dragId = this.mouse(layer, jo21, state.physicsPointer(layer, entry.dragPointer, true, false), config.force, config.frequency, config.damping);
                }
            }
            if (entry.dragId > 0) {
                if (state.pointerDown(config.button) && state.physicsHeld(entry.dragPointer)) {
                    auto jo22 = state.physicsPointer(layer, entry.dragPointer, false, true); this.target(entry.dragId, jo22, state.physicsPointer(layer, entry.dragPointer, false, false));
                } else {
                    this.remove(entry.dragId);
                    entry.dragId = 0;
                }
            }
        }
        if (elapsed <= 0) {
            return;
        }
        if (this.rate_GDPhysicsWorld == 0.0) {
            this.world_GDPhysicsWorld.clearForces();
            return;
        }
        float seconds = float((Math::min(100, elapsed) * this.rate_GDPhysicsWorld / 1000));
        { Iterator@ jeach2 = this.contactQueries_GDPhysicsWorld.iterator(); while (jeach2.hasNext()) {
            GDPhysicsWorld_Entry@ entry = cast<GDPhysicsWorld_Entry>(jeach2.next());
            entry.contacts.begin(entry.body);
        } }
        int steps = Math::min(60, Math::max(1, int(jdoubleToInt(Math::ceil(seconds * 60.0f)))));
        for (int frameIndex = 0; frameIndex < steps; frameIndex++) {
            if (!this.drives_GDPhysicsWorld.isEmpty()) {
                { Iterator@ jeach3 = this.drives_GDPhysicsWorld.keySet().iterator(); while (jeach3.hasNext()) {
                    Joint@ joint = cast<Joint>(jeach3.next());
                    (cast<GDPhysicsWorld_Drive>(this.drives_GDPhysicsWorld.get(joint))).step(joint, (float(steps) == 0 ? jdiv(float(steps), seconds) : seconds / float(steps)));
                } }
            }
            if (0.0f < seconds) {
                this.inverseStep_GDPhysicsWorld = (seconds == 0 ? jdiv(seconds, float(steps)) : float(steps) / seconds);
            }
            this.pool_GDPhysicsWorld.step(this.world_GDPhysicsWorld, (float(steps) == 0 ? jdiv(float(steps), seconds) : seconds / float(steps)), 8, 4);
            { Iterator@ jeach4 = this.contactQueries_GDPhysicsWorld.iterator(); while (jeach4.hasNext()) {
                GDPhysicsWorld_Entry@ entry = cast<GDPhysicsWorld_Entry>(jeach4.next());
                entry.contacts.sample(entry.body);
            } }
        }
        this.world_GDPhysicsWorld.clearForces();
        { Iterator@ jeach5 = this.bodies_GDPhysicsWorld.keySet().iterator(); while (jeach5.hasNext()) {
            GDGameLayer@ layer = cast<GDGameLayer>(jeach5.next());
            GDPhysicsWorld_Entry@ entry = cast<GDPhysicsWorld_Entry>(this.bodies_GDPhysicsWorld.get(layer));
            if (!entry.body.isActive() || entry.body.getType() is BodyType::STATIC) {
                continue;
            }
            GDObject@ anyType = layer.gdObject;
            Vec2@ position = entry.body.getPosition();
            entry.x = Math::round(position.x * this.scale_GDPhysicsWorld - float(anyType.width) * 0.5f);
            entry.y = Math::round(position.y * this.scale_GDPhysicsWorld - float(anyType.height) * 0.5f);
            entry.angle = int16(Math::round(Math::toDegrees(entry.body.getAngle()) % 360.0));
            layer.setPosition(entry.x, entry.y, layer.getZP());
            if (entry.angle != anyType.Angle()) {
                anyType.setAngle(entry.angle, layer);
            }
            layer.updateGDObject(elapsed);
            entry.angle = anyType.Angle();
        } }
        { Iterator@ jeach6 = this.cameraTargets_GDPhysicsWorld.keySet().iterator(); while (jeach6.hasNext()) {
            string camera = jstringOf(jeach6.next());
            GDGameLayer@ target = cast<GDGameLayer>(this.cameraTargets_GDPhysicsWorld.get(jbox(camera)));
            if (this.bodies_GDPhysicsWorld.containsKey(target) && !target.isDestroyed()) {
                GDObject@ focus = target.gdObject;
                GDUtil@ util = GDUtil::getInstance();
                auto jo23 = focus.X() + focus.width / 2 - util.SceneWindowWidth() / 2; state.centerWorldView(camera, jo23, focus.Y() + focus.height / 2 - util.SceneWindowHeight() / 2);
            }
        } }
        this.cameraTargets_GDPhysicsWorld.clear();
    }
}

class GDPhysicsWorld_Config : JObjectBase
{
    string activationName;
    BodyDef@ body;
    FixtureDef@ fixture;
    HashMap@ anchors;
    bool circle;
    double width;
    double height;
    double offsetX;
    double offsetY;
    bool draggable;
    string button;
    double force;
    double frequency;
    double damping;

    // Java field initializers run after the super constructor
    void jfields_GDPhysicsWorld_Config()
    {
        this.activationName = "";
        @this.body = BodyDef().jinit_BodyDef();
        @this.fixture = FixtureDef().jinit_FixtureDef();
        @this.anchors = HashMap().jinit_HashMap();
        
        
        
        
        
        
        this.button = "Left";
        
        
        
    }

    GDPhysicsWorld_Config@ jinit_GDPhysicsWorld_Config()
    {
        this.jfields_GDPhysicsWorld_Config();
        return this;
    }
}

class GDPhysicsWorld_Entry : JObjectBase
{
    Body@ body;
    GDPhysicsWorld_Config@ config;
    int x;
    int y;
    int16 angle;
    int seen;
    int dragId;
    int dragPointer;
    bool trackingContacts;
    GDPhysicsContacts@ contacts;

    // Java field initializers run after the super constructor
    void jfields_GDPhysicsWorld_Entry()
    {
        
        
        
        
        
        
        
        this.dragPointer = GDInstructionState::NO_PHYSICS_POINTER;
        
        @this.contacts = GDPhysicsContacts().jinit_GDPhysicsContacts();
    }
        

        GDPhysicsWorld_Entry@ jinit_GDPhysicsWorld_Entry(Body@ body, GDPhysicsWorld_Config@ config, GDObject@ anyType)
        {
            this.jfields_GDPhysicsWorld_Entry();
            @this.body = body;
            @this.config = config;
            this.x = anyType.X();
            this.y = anyType.Y();
            this.angle = anyType.Angle();
            return this;
        }
}

// collision filtering, while a bounded impulse follows the requested relative pose.
class GDPhysicsWorld_Drive : JObjectBase
{
    Vec2@ offset;
    float angle;
    float force;
    float torque;
    float correction;
        

        GDPhysicsWorld_Drive@ jinit_GDPhysicsWorld_Drive(GDInstruction@ data, float scale)
        {
            auto jo6 = (scale == 0 ? jdiv(scale, float(data.n(3))) : float(data.n(3)) / scale); @this.offset = Vec2::of(jo6, (scale == 0 ? jdiv(scale, float(data.n(4))) : float(data.n(4)) / scale));
            this.angle = float(Math::toRadians(data.n(5)));
            this.force = float(Math::max(0, data.n(6)));
            this.torque = float(Math::max(0, data.n(7)));
            this.correction = (int(data.p(8).length()) == 0 ? 0.3f : float(Math::max(0, Math::min(1, data.n(8)))));
            return this;
        }
        

        void step(Joint@ joint, float dt)
        {
            Body@ a = joint.getBodyA();
            Body@ b = joint.getBodyB();
            Vec2@ target = a.getWorldPoint(this.offset);
            Vec2@ error = target.sub(b.getPosition());
            auto jo7 = error.mulLocal((dt == 0 ? jdiv(dt, this.correction) : this.correction / dt)); Vec2@ desired = jo7.addLocal(a.getLinearVelocityFromWorldPoint(target)).subLocal(b.getLinearVelocity());
            float speed = desired.normalize();
            float arm = Vec2::cross(target.sub(a.getWorldCenter()), desired);
            float inverse = a.m_invMass + b.m_invMass + arm * arm * a.m_invI;
            if (0.0f < inverse && 0.0f < speed) {
                Vec2@ impulse = desired.mulLocal(Math::min(this.force * dt, (inverse == 0 ? jdiv(inverse, speed) : speed / inverse)));
                b.applyLinearImpulse(impulse, b.getWorldCenter());
                a.applyLinearImpulse(impulse.negate(), target);
            }
            float angularInverse = a.m_invI + b.m_invI;
            if (0.0f < angularInverse) {
                float delta = a.getAngle() + this.angle - b.getAngle();
                float required = (angularInverse == 0 ? jdiv(angularInverse, ((dt == 0 ? jdiv(dt, delta * this.correction) : delta * this.correction / dt) + a.getAngularVelocity() - b.getAngularVelocity())) : ((dt == 0 ? jdiv(dt, delta * this.correction) : delta * this.correction / dt) + a.getAngularVelocity() - b.getAngularVelocity()) / angularInverse);
                float impulse = Math::max(-this.torque * dt, Math::min(this.torque * dt, required));
                b.applyAngularImpulse(impulse);
                a.applyAngularImpulse(-impulse);
            }
        }
}

