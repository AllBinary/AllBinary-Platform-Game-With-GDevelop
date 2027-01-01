// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import java.util.HashMap
// import java.util.IdentityHashMap
// import java.util.Iterator
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.util.BasicArrayList
// import org.jbox2d.collision.shapes.CircleShape
// import org.jbox2d.collision.shapes.PolygonShape
// import org.jbox2d.common.Vec2
// import org.jbox2d.dynamics.Body
// import org.jbox2d.dynamics.BodyDef
// import org.jbox2d.dynamics.BodyType
// import org.jbox2d.dynamics.FixtureDef
// import org.jbox2d.dynamics.World
// import org.jbox2d.dynamics.joints.FrictionJointDef
// import org.jbox2d.dynamics.joints.GearJointDef
// import org.jbox2d.dynamics.joints.Joint
// import org.jbox2d.dynamics.joints.PrismaticJoint
// import org.jbox2d.dynamics.joints.RevoluteJoint
// import org.jbox2d.dynamics.joints.WheelJoint
// import org.jbox2d.dynamics.joints.MouseJoint
// import org.jbox2d.dynamics.joints.MouseJointDef
// import org.jbox2d.dynamics.joints.RevoluteJointDef

// One Box2D world per active scene. Only layouts with Physics2 request this class. 
@global export class GDPhysicsWorld extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPhysicsWorld";
    }
    pool: GDPhysicsPool | null = null;
    world: World | null = null;
    fixed: Body | null = null;
    bodies: IdentityHashMap | null = null;
    contactQueries: JArrayList | null = null;
    joints: JHashMap | null = null;
    cameraTargets: JHashMap | null = null;
    templates: JHashMap | null = null;
    sequence: i32 = 0;
    scale: f32 = 0.0;
    rate: f64 = 0.0;
    frame: i32 = 0;
    drives: IdentityHashMap | null = null;
    inverseStep: f32 = 0.0;

    jfields_GDPhysicsWorld(): void {
    this.pool = new GDPhysicsPool().jinit_GDPhysicsPool_0();
    this.world = World.withPool(Vec2.of(0, (<f32>9.8)), this.pool);
    this.fixed = this.world!.createBody(new BodyDef().jinit_BodyDef_0());
    this.bodies = new IdentityHashMap().jinit_IdentityHashMap_0();
    this.contactQueries = new JArrayList().jinit_JArrayList_0();
    this.joints = new JHashMap().jinit_JHashMap_0();
    this.cameraTargets = new JHashMap().jinit_JHashMap_0();
    this.templates = new JHashMap().jinit_JHashMap_0();
    this.sequence = 0;
    this.scale = (<f32>100.0);
    this.rate = 1.0;
    this.frame = 0;
    this.drives = new IdentityHashMap().jinit_IdentityHashMap_0();
    this.inverseStep = (<f32>60.0);
    }

    jinit_GDPhysicsWorld_0(): GDPhysicsWorld {
        super.jinit_JObject_0();
        this.jfields_GDPhysicsWorld();
        return this;
    }
    

    followCamera(name: string | null, layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        this.cameraTargets!.put(name, layer); if (JThrowable.pending !== null) return;
    }
    

    timeScale_0(): f64 {
        return this.rate;
    }
    

    timeScale_1(rate: f64): void {
        if (JThrowable.pending !== null) return;
        if (rate >= 0.0) {
            this.rate = rate;
        }
    }
    

    gravity(x: f64, y: f64): void {
        if (JThrowable.pending !== null) return;
        this.world!.setGravity(Vec2.of((<f32>(x)), (<f32>(y)))); if (JThrowable.pending !== null) return;
        const jiterable_1 = this.bodies!.values(); if (JThrowable.pending !== null) return;
        const jiterator_1 = jiterable_1!.iterator()!;
        while (jiterator_1.hasNext()) {
            let entry: Entry | null = changetype<Entry | null>(jiterator_1.next());
            entry!.body!.setAwake(true); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    ready(): bool {
        return this.frame > 0;
    }
    

    restorePlacement(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (!this.bodies!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let entry: Entry | null = changetype<Entry | null>(this.bodies!.get(layer)); if (JThrowable.pending !== null) return;
        let anyType: GDObject | null = layer!.gdObject;
        { const jo = entry; const jt = anyType!.X(); if (JThrowable.pending !== null) return; jo!.x = jt; }; if (JThrowable.pending !== null) return;
        { const jo = entry; const jt = anyType!.Y(); if (JThrowable.pending !== null) return; jo!.y = jt; }; if (JThrowable.pending !== null) return;
        { const jo = entry; const jt = anyType!.Angle_0(); if (JThrowable.pending !== null) return; jo!.angle = jt; }; if (JThrowable.pending !== null) return;
        entry!.body!.setTransform(this.center(anyType), (<f32>(JMath.toRadians(entry!.angle)))); if (JThrowable.pending !== null) return;
        entry!.body!.setLinearVelocity(new Vec2().jinit_Vec2_0()); if (JThrowable.pending !== null) return;
        entry!.body!.setAngularVelocity(0); if (JThrowable.pending !== null) return;
        entry!.body!.setAwake(true); if (JThrowable.pending !== null) return;
    }
    

    begin(scale: f64, gravityX: f64, gravityY: f64): void {
        if (JThrowable.pending !== null) return;
        this.cameraTargets!.clear(); if (JThrowable.pending !== null) return;
        if (this.frame == 0) {
            this.scale = (scale > 0.0 ? (<f32>(scale)) : 100);
            this.world!.setGravity(Vec2.of((<f32>(gravityX)), (<f32>(gravityY)))); if (JThrowable.pending !== null) return;
            this.world!.setAutoClearForces(false); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.frame++;
    }
    

    bind(layers: BasicArrayList | null, name: string | null, bodyType: string | null, shape: string | null, width: f64, height: f64, offsetX: f64, offsetY: f64, density: f64, friction: f64, restitution: f64, gravityScale: f64, linearDamping: f64, angularDamping: f64, fixedRotation: bool, bullet: bool, canSleep: bool, category: i32, mask: i32, draggable: bool, button: string | null, force: f64, frequency: f64, damping: f64): void {
        if (JThrowable.pending !== null) return;
        if (!this.templates!.containsKey(name)) { if (JThrowable.pending !== null) return;
            let config: Config | null = new Config().jinit_Config_0(); if (JThrowable.pending !== null) return;
            { const jo = config!.body; const jt = (JString.equals1("Static", bodyType) ? BodyType.STATIC : (JString.equals1("Kinematic", bodyType) ? BodyType.KINEMATIC : BodyType.DYNAMIC)); if (JThrowable.pending !== null) return; jo!.type = jt; }; if (JThrowable.pending !== null) return;
            config!.body!.bullet = bullet;
            config!.body!.fixedRotation = fixedRotation;
            config!.body!.allowSleep = canSleep;
            config!.body!.gravityScale = (<f32>(gravityScale));
            config!.body!.linearDamping = (<f32>(linearDamping));
            config!.body!.angularDamping = (<f32>(angularDamping));
            config!.fixture!.filter!.categoryBits = category;
            config!.fixture!.filter!.maskBits = mask;
            { const jo = config!.fixture; const jt = (<f32>(JMath.max(0, density))); if (JThrowable.pending !== null) return; jo!.density = jt; }; if (JThrowable.pending !== null) return;
            { const jo = config!.fixture; const jt = (<f32>(JMath.max(0, friction))); if (JThrowable.pending !== null) return; jo!.friction = jt; }; if (JThrowable.pending !== null) return;
            { const jo = config!.fixture; const jt = (<f32>(JMath.max(0, restitution))); if (JThrowable.pending !== null) return; jo!.restitution = jt; }; if (JThrowable.pending !== null) return;
            { const jo = config; const jt = JString.equals1("Circle", shape); if (JThrowable.pending !== null) return; jo!.circle = jt; }; if (JThrowable.pending !== null) return;
            config!.width = width;
            config!.height = height;
            config!.offsetX = offsetX;
            config!.offsetY = offsetY;
            config!.draggable = draggable;
            config!.button = button;
            config!.force = force;
            config!.frequency = frequency;
            config!.damping = damping;
            this.templates!.put(name, config); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < layers!.size()) && JThrowable.pending === null; i++) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(layers!.get(i)); if (JThrowable.pending !== null) return;
            if (layer!.isDestroyed()) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let entry: Entry | null = this.attach(layer, name); if (JThrowable.pending !== null) return;
            let anyType: GDObject | null = layer!.gdObject;
            entry!.seen = this.frame;
            if (entry!.x != anyType!.X() || entry!.y != anyType!.Y() || entry!.angle != anyType!.Angle_0()) { if (JThrowable.pending !== null) return;
                entry!.body!.setTransform(this.center(anyType), (<f32>(JMath.toRadians(anyType!.Angle_0())))); if (JThrowable.pending !== null) return;
                entry!.body!.setAwake(true); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    configureActivation(anyType: string | null, behavior: string | null): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.templates!.get(anyType); if (JThrowable.pending !== null) return; jnp(jo).activationName = behavior; }; if (JThrowable.pending !== null) return;
    }
    

    anchor(anyType: string | null, point: string | null, x: f64, y: f64): void {
        if (JThrowable.pending !== null) return;
        if (this.frame == 1) {
            jnp(this.templates!.get(anyType)).anchors!.put(point, Vec2.of((<f32>(x)), (<f32>(y)))); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    hasAnchor(layer: GDGameLayer | null, name: string | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.bodies!.containsKey(layer) && (jnp(this.bodies!.get(layer)).config!.anchors!.containsKey(name) || JString.equalsIgnoreCase1("Centre", name) || JString.equalsIgnoreCase1("Center", name));
    }
    

    anchorValue(layer: GDGameLayer | null, name: string | null, horizontal: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let entry: Entry | null = changetype<Entry | null>(this.bodies!.get(layer)); if (JThrowable.pending !== null) return 0.0;
        let anyType: GDObject | null = layer!.gdObject;
        if (!entry!.config!.anchors!.containsKey(name)) { if (JThrowable.pending !== null) return 0.0;
            return (<f64>((horizontal ? anyType!.CenterX() : anyType!.CenterY())));
        } if (JThrowable.pending !== null) return 0.0;
        let point: Vec2 | null = entry!.config!.anchors!.get(name); if (JThrowable.pending !== null) return 0.0;
        let local: Vec2 | null = this.point((<f64>(point!.x * JMath.abs(anyType!.scaleX))) - (<f64>(anyType!.width)) * 0.5, (<f64>(point!.y * JMath.abs(anyType!.scaleY))) - (<f64>(anyType!.height)) * 0.5); if (JThrowable.pending !== null) return 0.0;
        let worldPoint: Vec2 | null = entry!.body!.getWorldPoint(local); if (JThrowable.pending !== null) return 0.0;
        return (<f64>(this.scale * ((horizontal ? worldPoint!.x : worldPoint!.y))));
    }
    

    point(x: f64, y: f64): Vec2 | null {
        if (JThrowable.pending !== null) return null;
        return Vec2.of((<f32>((x / (<f64>(this.scale))))), (<f32>((y / (<f64>(this.scale))))));
    }
    

    center(anyType: GDObject | null): Vec2 | null {
        if (JThrowable.pending !== null) return null;
        return this.point((<f64>((<f64>(anyType!.X())))) + (<f64>(anyType!.width)) * 0.5, (<f64>((<f64>(anyType!.Y())))) + (<f64>(anyType!.height)) * 0.5);
    }
    

    attach(layer: GDGameLayer | null, name: string | null): Entry | null {
        if (JThrowable.pending !== null) return null;
        if (this.bodies!.containsKey(layer)) { if (JThrowable.pending !== null) return null;
            return this.bodies!.get(layer);
        } if (JThrowable.pending !== null) return null;
        let config: Config | null = changetype<Config | null>(this.templates!.get(name)); if (JThrowable.pending !== null) return null;
        if (config == null) {
            { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1(jstr("Missing Physics2 definition ") + jstr(name))); return null; }
        } if (JThrowable.pending !== null) return null;
        let anyType: GDObject | null = layer!.gdObject;
        config!.body!.position!.set(this.center(anyType)); if (JThrowable.pending !== null) return null;
        { const jo = config!.body; const jt = (<f32>(JMath.toRadians(anyType!.Angle_0()))); if (JThrowable.pending !== null) return null; jo!.angle = jt; }; if (JThrowable.pending !== null) return null;
        let body: Body | null = this.world!.createBody(config!.body); if (JThrowable.pending !== null) return null;
        if (config!.circle) {
            let circle: CircleShape | null = new CircleShape().jinit_CircleShape_0(); if (JThrowable.pending !== null) return null;
            circle!.m_p!.set(this.point(config!.offsetX, config!.offsetY)); if (JThrowable.pending !== null) return null;
            let radius: f64 = (config!.width > 0 ? config!.width : (<f64>((anyType!.width + anyType!.height))) * 0.25);
            { const jo = circle; const jt = (<f32>((JMath.max(0.1, radius) / (<f64>(this.scale))))); if (JThrowable.pending !== null) return null; jo!.m_radius = jt; }; if (JThrowable.pending !== null) return null;
            config!.fixture!.shape = circle;
        } else {
            let rectangle: PolygonShape | null = new PolygonShape().jinit_PolygonShape_0(); if (JThrowable.pending !== null) return null;
            let w: f64 = (config!.width > 0 ? config!.width : anyType!.width);
            let h: f64 = (config!.height > 0 ? config!.height : anyType!.height);
            rectangle!.setAsOrientedBox((<f32>((JMath.max(0.1, w) * 0.5 / (<f64>(this.scale))))), (<f32>((JMath.max(0.1, h) * 0.5 / (<f64>(this.scale))))), this.point(config!.offsetX, config!.offsetY), 0); if (JThrowable.pending !== null) return null;
            config!.fixture!.shape = rectangle;
        } if (JThrowable.pending !== null) return null;
        body!.createFixture(config!.fixture); if (JThrowable.pending !== null) return null;
        let entry: Entry | null = new Entry().jinit_Entry_3(body, config, anyType); if (JThrowable.pending !== null) return null;
        entry!.seen = this.frame;
        this.bodies!.put(layer, entry); if (JThrowable.pending !== null) return null;
        return entry;
    }
    

    connect(type: string | null, first: GDGameLayer | null, second: GDGameLayer | null, data: GDInstruction | null): i32 {
        if (JThrowable.pending !== null) return 0;
        if (first == second) {
            return 0;
        }
        let a: Body | null = this.body(first); if (JThrowable.pending !== null) return 0;
        let b: Body | null = this.body(second); if (JThrowable.pending !== null) return 0;
        if (JString.equals1(type, "Physics2::AddMotorJoint")) { if (JThrowable.pending !== null) return 0;
            let link: FrictionJointDef | null = new FrictionJointDef().jinit_FrictionJointDef_0(); if (JThrowable.pending !== null) return 0;
            link!.bodyA = a;
            link!.bodyB = b;
            { const jo = link; const jt = GDPhysicsJoints.enabled(data!.p(9)); if (JThrowable.pending !== null) return 0; jo!.collideConnected = jt; }; if (JThrowable.pending !== null) return 0;
            let drive: Drive | null = new Drive().jinit_Drive_2(data, this.scale); if (JThrowable.pending !== null) return 0;
            let handle: Joint | null = this.world!.createJoint(link); if (JThrowable.pending !== null) return 0;
            this.drives!.put(handle, drive); if (JThrowable.pending !== null) return 0;
            return this.add(handle);
        } if (JThrowable.pending !== null) return 0;
        return this.add(this.world!.createJoint(GDPhysicsJoints.create(type, a, b, data, this.scale)));
    }
    

    gear(data: GDInstruction | null): i32 {
        if (JThrowable.pending !== null) return 0;
        let first: Joint | null = changetype<Joint | null>(this.joints!.get(jbox(JMath.toInt(data!.n(2))))); if (JThrowable.pending !== null) return 0;
        let second: Joint | null = changetype<Joint | null>(this.joints!.get(jbox(JMath.toInt(data!.n(3))))); if (JThrowable.pending !== null) return 0;
        if (first == second || !((first instanceof RevoluteJoint) || (first instanceof PrismaticJoint)) || !((second instanceof RevoluteJoint) || (second instanceof PrismaticJoint))) {
            return 0;
        }
        let gear: GearJointDef | null = new GearJointDef().jinit_GearJointDef_0(); if (JThrowable.pending !== null) return 0;
        gear!.joint1 = first;
        gear!.joint2 = second;
        { const jo = gear; const jt = first!.getBodyB(); if (JThrowable.pending !== null) return 0; jo!.bodyA = jt; }; if (JThrowable.pending !== null) return 0;
        { const jo = gear; const jt = second!.getBodyB(); if (JThrowable.pending !== null) return 0; jo!.bodyB = jt; }; if (JThrowable.pending !== null) return 0;
        { const jo = gear; const jt = (JString.length0(jsnp(data!.p(4))) == 0 ? 1 : (<f32>(data!.n(4)))); if (JThrowable.pending !== null) return 0; jo!.ratio = jt; }; if (JThrowable.pending !== null) return 0;
        { const jo = gear; const jt = GDPhysicsJoints.enabled(data!.p(5)); if (JThrowable.pending !== null) return 0; jo!.collideConnected = jt; }; if (JThrowable.pending !== null) return 0;
        return this.add(this.world!.createJoint(gear));
    }
    

    sleeping(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.bodies!.containsKey(layer) && !jnp(this.body(layer)).isAwake();
    }
    

    firstJointBody(layer: GDGameLayer | null, id: i32): bool {
        if (JThrowable.pending !== null) return false;
        return this.joints!.containsKey(jbox(id)) && this.bodies!.containsKey(layer) && jnp(this.joints!.get(jbox(id))).getBodyA() == this.body(layer);
    }
    

    changeGravityY(data: GDInstruction | null): void {
        if (JThrowable.pending !== null) return;
        this.gravity(jnp<Vec2 | null>(this.world!.getGravity()).x, data!.speedValue(jnp<Vec2 | null>(this.world!.getGravity()).y, 2)); if (JThrowable.pending !== null) return;
    }
    

    jointValue(property: string | null, id: i32): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let joint: Joint | null = changetype<Joint | null>(this.joints!.get(jbox(id))); if (JThrowable.pending !== null) return 0.0;
        if (this.drives!.containsKey(joint)) { if (JThrowable.pending !== null) return 0.0;
            let drive: Drive | null = changetype<Drive | null>(this.drives!.get(joint)); if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("MotorJointOffsetX", property)) { if (JThrowable.pending !== null) return 0.0;
                return drive!.offset!.x * this.scale;
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("MotorJointOffsetY", property)) { if (JThrowable.pending !== null) return 0.0;
                return drive!.offset!.y * this.scale;
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("MotorJointAngularOffset", property)) { if (JThrowable.pending !== null) return 0.0;
                return JMath.toDegrees(drive!.angle);
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("MotorJointMaxForce", property)) { if (JThrowable.pending !== null) return 0.0;
                return drive!.force;
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("MotorJointMaxTorque", property)) { if (JThrowable.pending !== null) return 0.0;
                return drive!.torque;
            } if (JThrowable.pending !== null) return 0.0;
            if (JString.equals1("MotorJointCorrectionFactor", property)) { if (JThrowable.pending !== null) return 0.0;
                return drive!.correction;
            } if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        return GDPhysicsJointSettings.read(this.joints, joint, property, this.scale, this.inverseStep);
    }
    

    adjustJoint(type: string | null, data: GDInstruction | null): void {
        if (JThrowable.pending !== null) return;
        let id: i32 = JMath.toInt(data!.n(2)); if (JThrowable.pending !== null) return;
        if (!this.joints!.containsKey(jbox(id))) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let joint: Joint | null = changetype<Joint | null>(this.joints!.get(jbox(id))); if (JThrowable.pending !== null) return;
        let property: string | null = JString.substring1(type, JString.length0("Physics2::")); if (JThrowable.pending !== null) return;
        jnp<Body | null>(joint!.getBodyA()).setAwake(true); if (JThrowable.pending !== null) return;
        jnp<Body | null>(joint!.getBodyB()).setAwake(true); if (JThrowable.pending !== null) return;
        if (JString.startsWith1(property, "Enable")) { if (JThrowable.pending !== null) return;
            let enabled: bool = GDPhysicsJoints.enabled(data!.p(3)); if (JThrowable.pending !== null) return;
            if ((joint instanceof RevoluteJoint)) {
                if (JString.equals1(property, "EnableRevoluteJointLimits")) { if (JThrowable.pending !== null) return;
                    (changetype<RevoluteJoint | null>(joint))!.enableLimit(enabled); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "EnableRevoluteJointMotor")) { if (JThrowable.pending !== null) return;
                    (changetype<RevoluteJoint | null>(joint))!.enableMotor(enabled); if (JThrowable.pending !== null) return;
                } } if (JThrowable.pending !== null) return;
            } else if ((joint instanceof PrismaticJoint)) {
                if (JString.equals1(property, "EnablePrismaticJointLimits")) { if (JThrowable.pending !== null) return;
                    (changetype<PrismaticJoint | null>(joint))!.enableLimit(enabled); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "EnablePrismaticJointMotor")) { if (JThrowable.pending !== null) return;
                    (changetype<PrismaticJoint | null>(joint))!.enableMotor(enabled); if (JThrowable.pending !== null) return;
                } } if (JThrowable.pending !== null) return;
            } else if ((joint instanceof WheelJoint) && JString.equals1(property, "EnableWheelJointMotor")) { if (JThrowable.pending !== null) return;
                (changetype<WheelJoint | null>(joint))!.enableMotor(enabled); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "RevoluteJointLimits") && (joint instanceof RevoluteJoint)) { if (JThrowable.pending !== null) return;
            let lower: f32 = (<f32>(JMath.toRadians(data!.n(3)))); if (JThrowable.pending !== null) return;
            let upper: f32 = (<f32>(JMath.toRadians(data!.n(4)))); if (JThrowable.pending !== null) return;
            if (lower <= upper) {
                (changetype<RevoluteJoint | null>(joint))!.setLimits(lower, upper); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "PrismaticJointLimits") && (joint instanceof PrismaticJoint)) { if (JThrowable.pending !== null) return;
            let lower: f32 = (<f32>(data!.n(3))) / this.scale; if (JThrowable.pending !== null) return;
            let upper: f32 = (<f32>(data!.n(4))) / this.scale; if (JThrowable.pending !== null) return;
            if (lower <= upper) {
                (changetype<PrismaticJoint | null>(joint))!.setLimits(lower, upper); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (this.drives!.containsKey(joint)) { if (JThrowable.pending !== null) return;
            let drive: Drive | null = changetype<Drive | null>(this.drives!.get(joint)); if (JThrowable.pending !== null) return;
            if (JString.equals1(property, "MotorJointOffset")) { if (JThrowable.pending !== null) return;
                drive!.offset!.setXY((<f32>(data!.n(3))) / this.scale, (<f32>(data!.n(4))) / this.scale); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return;
                let value: f32 = (<f32>(data!.speedValue(this.jointValue(property, id), 3))); if (JThrowable.pending !== null) return;
                if (JString.equals1(property, "MotorJointMaxForce") && value >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                    drive!.force = value;
                } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "MotorJointMaxTorque") && value >= (<f32>0.0)) { if (JThrowable.pending !== null) return;
                    drive!.torque = value;
                } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "MotorJointCorrectionFactor") && value >= (<f32>0.0) && value <= (<f32>1.0)) { if (JThrowable.pending !== null) return;
                    drive!.correction = value;
                } else { if (JThrowable.pending !== null) return; if (JString.equals1(property, "MotorJointAngularOffset")) { if (JThrowable.pending !== null) return;
                    { const jo = drive; const jt = (<f32>(JMath.toRadians(value))); if (JThrowable.pending !== null) return; jo!.angle = jt; }; if (JThrowable.pending !== null) return;
                } } } } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            GDPhysicsJointSettings.update(joint, property, data!.speedValue(this.jointValue(property, id), 3), this.scale); if (JThrowable.pending !== null) return;
        } } } } if (JThrowable.pending !== null) return;
    }
    

    add(joint: Joint | null): i32 {
        if (JThrowable.pending !== null) return 0;
        let id: i32 = ++this.sequence;
        this.joints!.put(jbox(id), joint); if (JThrowable.pending !== null) return 0;
        jnp<Body | null>(joint!.getBodyB()).setAwake(true); if (JThrowable.pending !== null) return 0;
        return id;
    }
    

    mouse(layer: GDGameLayer | null, x: f64, y: f64, force: f64, frequency: f64, damping: f64): i32 {
        if (JThrowable.pending !== null) return 0;
        let joint: MouseJointDef | null = new MouseJointDef().jinit_MouseJointDef_0(); if (JThrowable.pending !== null) return 0;
        joint!.bodyA = this.fixed;
        { const jo = joint; const jt = jnp(this.attach(layer, layer!.gdObject!.name)).body; if (JThrowable.pending !== null) return 0; jo!.bodyB = jt; }; if (JThrowable.pending !== null) return 0;
        joint!.target!.set(this.point(x, y)); if (JThrowable.pending !== null) return 0;
        { const jo = joint; const jt = (<f32>(JMath.max(0, force))); if (JThrowable.pending !== null) return 0; jo!.maxForce = jt; }; if (JThrowable.pending !== null) return 0;
        joint!.frequencyHz = (frequency > 0.0 ? (<f32>(frequency)) : 1);
        { const jo = joint; const jt = (<f32>(JMath.max(0, damping))); if (JThrowable.pending !== null) return 0; jo!.dampingRatio = jt; }; if (JThrowable.pending !== null) return 0;
        return this.add(this.world!.createJoint(joint));
    }
    

    target(id: i32, x: f64, y: f64): void {
        if (JThrowable.pending !== null) return;
        if ((this.joints!.get(jbox(id)) instanceof MouseJoint)) { if (JThrowable.pending !== null) return;
            jnp((changetype<MouseJoint | null>(this.joints!.get(jbox(id))))).setTarget(this.point(x, y)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    remove(id: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.joints!.containsKey(jbox(id))) { if (JThrowable.pending !== null) return;
            let joint: Joint | null = changetype<Joint | null>(this.joints!.remove1(jbox(id))); if (JThrowable.pending !== null) return;
            this.drives!.remove1(joint); if (JThrowable.pending !== null) return;
            this.world!.destroyJoint(joint); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    pivot(layer: GDGameLayer | null, x: f64, y: f64, limit: bool, reference: f64, lower: f64, upper: f64, motor: bool, speed: f64, torque: f64): i32 {
        if (JThrowable.pending !== null) return 0;
        let joint: RevoluteJointDef | null = new RevoluteJointDef().jinit_RevoluteJointDef_0(); if (JThrowable.pending !== null) return 0;
        joint!.initialize(this.fixed, jnp(this.attach(layer, layer!.gdObject!.name)).body, this.point(x, y)); if (JThrowable.pending !== null) return 0;
        { const jo = joint; const jt = (<f32>(JMath.toRadians(reference))); if (JThrowable.pending !== null) return 0; jo!.referenceAngle = jt; }; if (JThrowable.pending !== null) return 0;
        joint!.enableLimit = limit;
        { const jo = joint; const jt = (<f32>(JMath.toRadians(lower))); if (JThrowable.pending !== null) return 0; jo!.lowerAngle = jt; }; if (JThrowable.pending !== null) return 0;
        { const jo = joint; const jt = (<f32>(JMath.toRadians(upper))); if (JThrowable.pending !== null) return 0; jo!.upperAngle = jt; }; if (JThrowable.pending !== null) return 0;
        joint!.enableMotor = motor;
        { const jo = joint; const jt = (<f32>(JMath.toRadians(speed))); if (JThrowable.pending !== null) return 0; jo!.motorSpeed = jt; }; if (JThrowable.pending !== null) return 0;
        joint!.maxMotorTorque = (<f32>(torque));
        return this.add(this.world!.createJoint(joint));
    }
    

    reactionForce(id: i32): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (!this.joints!.containsKey(jbox(id))) { if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        let force: Vec2 | null = new Vec2().jinit_Vec2_0(); if (JThrowable.pending !== null) return 0.0;
        jnp(this.joints!.get(jbox(id))).getReactionForce(60, force); if (JThrowable.pending !== null) return 0.0;
        return (<f64>(force!.length()));
    }
    

    body(layer: GDGameLayer | null): Body | null {
        if (JThrowable.pending !== null) return null;
        return jnp(this.attach(layer, layer!.gdObject!.name)).body;
    }
    

    stationary(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return jnp(this.body(layer)).getType() == BodyType.STATIC;
    }
    

    stationaryMode(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        jnp(this.body(layer)).setType(BodyType.STATIC); if (JThrowable.pending !== null) return;
    }
    

    fixedRotation(layer: GDGameLayer | null, fixed: bool): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        if (body!.isFixedRotation() != fixed) { if (JThrowable.pending !== null) return;
            if (fixed) {
                body!.setAngularVelocity(0); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            body!.setFixedRotation(fixed); if (JThrowable.pending !== null) return;
            body!.setAwake(true); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    resizeCircle(layer: GDGameLayer | null, diameter: i32): void {
        if (JThrowable.pending !== null) return;
        let entry: Entry | null = changetype<Entry | null>(this.bodies!.get(layer)); if (JThrowable.pending !== null) return;
        if (entry == null || !entry!.config!.circle) {
            return;
        }
        let circle: CircleShape | null = new CircleShape().jinit_CircleShape_0(); if (JThrowable.pending !== null) return;
        circle!.m_p!.set(this.point(entry!.config!.offsetX, entry!.config!.offsetY)); if (JThrowable.pending !== null) return;
        { const jo = circle; const jt = (<f32>((JMath.max(0.1, (<f64>(diameter)) * 0.5) / (<f64>(this.scale))))); if (JThrowable.pending !== null) return; jo!.m_radius = jt; }; if (JThrowable.pending !== null) return;
        entry!.config!.fixture!.shape = circle;
        entry!.body!.destroyFixture(entry!.body!.getFixtureList()); if (JThrowable.pending !== null) return;
        entry!.body!.createFixture(entry!.config!.fixture); if (JThrowable.pending !== null) return;
        entry!.body!.setTransform(this.center(layer!.gdObject), entry!.body!.getAngle()); if (JThrowable.pending !== null) return;
    }
    

    velocity_2(layer: GDGameLayer | null, velocityX: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        let v: Vec2 | null = jnp(this.body(layer)).getLinearVelocity(); if (JThrowable.pending !== null) return 0.0;
        return (<f64>(((velocityX ? v!.x : v!.y)) * this.scale));
    }
    

    velocity_3(layer: GDGameLayer | null, x: f64, y: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return;
        body!.setLinearVelocity(this.point(x, y)); if (JThrowable.pending !== null) return;
        body!.setAwake(true); if (JThrowable.pending !== null) return;
    }
    

    damping_1(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return (<f64>(jnp(this.body(layer)).getLinearDamping()));
    }
    

    damping_2(layer: GDGameLayer | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        jnp(this.body(layer)).setLinearDamping((<f32>(JMath.max(0, value)))); if (JThrowable.pending !== null) return;
    }
    

    torque(layer: GDGameLayer | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        jnp(this.body(layer)).applyTorque((<f32>(value))); if (JThrowable.pending !== null) return;
    }
    

    dragging(layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.bodies!.containsKey(layer) && jnp(this.bodies!.get(layer)).dragId > 0;
    }
    

    release(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (this.dragging(layer)) { if (JThrowable.pending !== null) return;
            let entry: Entry | null = changetype<Entry | null>(this.bodies!.get(layer)); if (JThrowable.pending !== null) return;
            this.remove(entry!.dragId); if (JThrowable.pending !== null) return;
            entry!.dragId = 0;
        } if (JThrowable.pending !== null) return;
    }
    

    dragButton(layer: GDGameLayer | null, name: string | null): void {
        if (JThrowable.pending !== null) return;
        if (this.bodies!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            { const jo = jnp(this.bodies!.get(layer)).config; if (JThrowable.pending !== null) return; jo!.button = name; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    dragSetting(layer: GDGameLayer | null, property: string | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        if (!this.bodies!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let config: Config | null = jnp(this.bodies!.get(layer)).config; if (JThrowable.pending !== null) return;
        if (JString.equals1("SetMaxForce", property)) { if (JThrowable.pending !== null) return;
            config!.force = value;
        } if (JThrowable.pending !== null) return;
        if (JString.equals1("SetFrequency", property)) { if (JThrowable.pending !== null) return;
            config!.frequency = value;
        } if (JThrowable.pending !== null) return;
        if (JString.equals1("SetDamping", property)) { if (JThrowable.pending !== null) return;
            config!.damping = value;
        } if (JThrowable.pending !== null) return;
    }
    

    mass(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (!this.bodies!.containsKey(layer) && !this.templates!.containsKey(layer!.gdObject!.name)) { if (JThrowable.pending !== null) return 0.0;
            return 0.0;
        } if (JThrowable.pending !== null) return 0.0;
        let body: Body | null = this.body(layer); if (JThrowable.pending !== null) return 0.0;
        body!.setAwake(true); if (JThrowable.pending !== null) return 0.0;
        return (<f64>(body!.getMass()));
    }
    

    massCenter(layer: GDGameLayer | null, horizontal: bool): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (!this.bodies!.containsKey(layer) && !this.templates!.containsKey(layer!.gdObject!.name)) { if (JThrowable.pending !== null) return 0.0;
            return (<f64>((horizontal ? layer!.gdObject!.CenterX() : layer!.gdObject!.CenterY())));
        } if (JThrowable.pending !== null) return 0.0;
        let center: Vec2 | null = jnp(this.body(layer)).getWorldCenter(); if (JThrowable.pending !== null) return 0.0;
        return (<f64>(((horizontal ? center!.x : center!.y)) * this.scale));
    }
    

    impulseToward(layer: GDGameLayer | null, magnitude: f64, x: f64, y: f64, px: f64, py: f64): void {
        if (JThrowable.pending !== null) return;
        let position: Vec2 | null = jnp(this.body(layer)).getPosition(); if (JThrowable.pending !== null) return;
        let angle: f64 = JMath.atan2(y / (<f64>(this.scale)) - (<f64>(position!.y)), x / (<f64>(this.scale)) - (<f64>(position!.x))); if (JThrowable.pending !== null) return;
        this.impulseAt(layer, magnitude * JMath.cos(angle), magnitude * JMath.sin(angle), px, py); if (JThrowable.pending !== null) return;
    }
    

    impulseAt(layer: GDGameLayer | null, x: f64, y: f64, px: f64, py: f64): void {
        if (JThrowable.pending !== null) return;
        jnp(this.body(layer)).applyLinearImpulse(Vec2.of((<f32>(x)), (<f32>(y))), this.point(px, py)); if (JThrowable.pending !== null) return;
    }
    

    forceAt(layer: GDGameLayer | null, x: f64, y: f64, px: f64, py: f64): void {
        if (JThrowable.pending !== null) return;
        jnp(this.body(layer)).applyForce(Vec2.of((<f32>(x)), (<f32>(y))), this.point(px, py)); if (JThrowable.pending !== null) return;
    }
    

    dynamic(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        jnp(this.attach(layer, layer!.gdObject!.name)).body!.setType(BodyType.DYNAMIC); if (JThrowable.pending !== null) return;
    }
    

    force(layer: GDGameLayer | null, strength: f64, x: f64, y: f64, px: f64, py: f64): void {
        if (JThrowable.pending !== null) return;
        let body: Body | null = jnp(this.attach(layer, layer!.gdObject!.name)).body; if (JThrowable.pending !== null) return;
        let direction: Vec2 | null = jnp(this.point(x, y)).sub(body!.getPosition()); if (JThrowable.pending !== null) return;
        if (direction!.normalize() > (<f32>0.0)) { if (JThrowable.pending !== null) return;
            body!.applyForce(direction!.mulLocal((<f32>(strength))), this.point(px, py)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    touching_3_GDGameLayerArrayListboolean(layer: GDGameLayer | null, others: JArrayList | null, started: bool): bool {
        if (JThrowable.pending !== null) return false;
        const jiterable_2 = others;
        const jiterator_2 = jiterable_2!.iterator()!;
        while (jiterator_2.hasNext()) {
            let other: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_2.next());
            if (this.touching_3_GDGameLayerGDGameLayerboolean(layer, other, started)) { if (JThrowable.pending !== null) return false;
                return true;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return false;
    }
    

    touching_3_GDGameLayerGDGameLayerboolean(layer: GDGameLayer | null, other: GDGameLayer | null, started: bool): bool {
        if (JThrowable.pending !== null) return false;
        if (!this.bodies!.containsKey(layer)) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let entry: Entry | null = changetype<Entry | null>(this.bodies!.get(layer)); if (JThrowable.pending !== null) return false;
        if (!entry!.trackingContacts) {
            entry!.trackingContacts = true;
            entry!.contacts!.sample(entry!.body); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return this.bodies!.containsKey(other) && entry!.contacts!.touching(jnp(this.bodies!.get(other)).body, started);
    }
    

    step(state: GDInstructionState | null, elapsed: i64): void {
        if (JThrowable.pending !== null) return;
        this.contactQueries!.clear(); if (JThrowable.pending !== null) return;
        let it: JIterator | null = jnp(this.bodies!.keySet()).iterator(); if (JThrowable.pending !== null) return;
        while ((it!.hasNext()) && JThrowable.pending === null) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(it!.next()); if (JThrowable.pending !== null) return;
            let entry: Entry | null = changetype<Entry | null>(this.bodies!.get(layer)); if (JThrowable.pending !== null) return;
            if (entry!.seen == this.frame && !layer!.isDestroyed()) { if (JThrowable.pending !== null) return;
                let anyType: GDObject | null = layer!.gdObject;
                let moved: bool = (entry!.x != anyType!.X() || entry!.y != anyType!.Y()) && state!.eventForces!.speed(layer) > 0.0; if (JThrowable.pending !== null) return;
                if (moved || entry!.angle != anyType!.Angle_0()) { if (JThrowable.pending !== null) return;
                    let position: Vec2 | null = (moved ? this.center(anyType) : entry!.body!.getPosition()); if (JThrowable.pending !== null) return;
                    entry!.body!.setTransform(position, (<f32>(JMath.toRadians(anyType!.Angle_0())))); if (JThrowable.pending !== null) return;
                    entry!.body!.setAwake(true); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (entry!.seen != this.frame || layer!.isDestroyed()) { if (JThrowable.pending !== null) return;
                let joints: JIterator | null = jnp(this.joints!.values()).iterator(); if (JThrowable.pending !== null) return;
                while ((joints!.hasNext()) && JThrowable.pending === null) {
                    let joint: Joint | null = changetype<Joint | null>(joints!.next()); if (JThrowable.pending !== null) return;
                    if (joint!.getBodyB() == entry!.body || joint!.getBodyA() == entry!.body) { if (JThrowable.pending !== null) return;
                        this.drives!.remove1(joint); if (JThrowable.pending !== null) return;
                        joints!.remove(); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                this.world!.destroyBody(entry!.body); if (JThrowable.pending !== null) return;
                it!.remove(); if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let config: Config | null = entry!.config;
            if (JString.length0(config!.activationName) > 0) { if (JThrowable.pending !== null) return;
                let active: bool = state!.enabled(layer, config!.activationName); if (JThrowable.pending !== null) return;
                if (entry!.body!.isActive() != active) { if (JThrowable.pending !== null) return;
                    if (active) {
                        entry!.body!.setTransform(this.center(layer!.gdObject), (<f32>(JMath.toRadians(layer!.gdObject!.Angle_0())))); if (JThrowable.pending !== null) return;
                        entry!.body!.setAwake(true); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    entry!.body!.setActive(active); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                if (!active) {
                    if (entry!.dragId > 0) {
                        this.remove(entry!.dragId); if (JThrowable.pending !== null) return;
                        entry!.dragId = 0;
                    } if (JThrowable.pending !== null) return;
                    entry!.contacts!.begin(entry!.body); if (JThrowable.pending !== null) return;
                    continue;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (entry!.trackingContacts) {
                this.contactQueries!.add1(entry); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (!config!.draggable) {
                continue;
            }
            if (entry!.dragId == 0 && state!.touchStarted && state!.pointerDown_1(config!.button)) { if (JThrowable.pending !== null) return;
                { const jo = entry; const jt = state!.physicsPress(layer); if (JThrowable.pending !== null) return; jo!.dragPointer = jt; }; if (JThrowable.pending !== null) return;
                if (entry!.dragPointer != GDInstructionState.NO_PHYSICS_POINTER) {
                    { const jo = entry; const jt = this.mouse(layer, state!.physicsPointer(layer, entry!.dragPointer, true, true), state!.physicsPointer(layer, entry!.dragPointer, true, false), config!.force, config!.frequency, config!.damping); if (JThrowable.pending !== null) return; jo!.dragId = jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (entry!.dragId > 0) {
                if (state!.pointerDown_1(config!.button) && state!.physicsHeld(entry!.dragPointer)) { if (JThrowable.pending !== null) return;
                    this.target(entry!.dragId, state!.physicsPointer(layer, entry!.dragPointer, false, true), state!.physicsPointer(layer, entry!.dragPointer, false, false)); if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    this.remove(entry!.dragId); if (JThrowable.pending !== null) return;
                    entry!.dragId = 0;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (elapsed <= (<i64>0)) {
            return;
        }
        if (this.rate == 0.0) {
            this.world!.clearForces(); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let seconds: f32 = (<f32>(((<f64>((<f64>(JMath.min(100, elapsed))))) * this.rate / 1000.0))); if (JThrowable.pending !== null) return;
        const jiterable_3 = this.contactQueries;
        const jiterator_3 = jiterable_3!.iterator()!;
        while (jiterator_3.hasNext()) {
            let entry: Entry | null = changetype<Entry | null>(jiterator_3.next());
            entry!.contacts!.begin(entry!.body); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let steps: i32 = JMath.min(60, JMath.max(1, JMath.toInt(JMath.ceil(seconds * (<f32>60.0))))); if (JThrowable.pending !== null) return;
        for (let frameIndex: i32 = 0; frameIndex < steps; frameIndex++) {
            if (!this.drives!.isEmpty()) { if (JThrowable.pending !== null) return;
                const jiterable_4 = this.drives!.keySet(); if (JThrowable.pending !== null) return;
                const jiterator_4 = jiterable_4!.iterator()!;
                while (jiterator_4.hasNext()) {
                    let joint: Joint | null = changetype<Joint | null>(jiterator_4.next());
                    jnp(this.drives!.get(joint)).step(joint, seconds / (<f32>(steps))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (seconds > (<f32>0.0)) {
                { const jt = (<f32>(steps)) / seconds; if (JThrowable.pending !== null) return; this.inverseStep = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.pool!.step(this.world, seconds / (<f32>(steps)), 8, 4); if (JThrowable.pending !== null) return;
            const jiterable_5 = this.contactQueries;
            const jiterator_5 = jiterable_5!.iterator()!;
            while (jiterator_5.hasNext()) {
                let entry: Entry | null = changetype<Entry | null>(jiterator_5.next());
                entry!.contacts!.sample(entry!.body); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.world!.clearForces(); if (JThrowable.pending !== null) return;
        const jiterable_6 = this.bodies!.keySet(); if (JThrowable.pending !== null) return;
        const jiterator_6 = jiterable_6!.iterator()!;
        while (jiterator_6.hasNext()) {
            let layer: GDGameLayer | null = changetype<GDGameLayer | null>(jiterator_6.next());
            let entry: Entry | null = changetype<Entry | null>(this.bodies!.get(layer)); if (JThrowable.pending !== null) return;
            if (!entry!.body!.isActive() || entry!.body!.getType() == BodyType.STATIC) { if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            let anyType: GDObject | null = layer!.gdObject;
            let position: Vec2 | null = entry!.body!.getPosition(); if (JThrowable.pending !== null) return;
            { const jo = entry; const jt = JMath.roundf(position!.x * this.scale - (<f32>(anyType!.width)) * (<f32>0.5)); if (JThrowable.pending !== null) return; jo!.x = jt; }; if (JThrowable.pending !== null) return;
            { const jo = entry; const jt = JMath.roundf(position!.y * this.scale - (<f32>(anyType!.height)) * (<f32>0.5)); if (JThrowable.pending !== null) return; jo!.y = jt; }; if (JThrowable.pending !== null) return;
            { const jo = entry; const jt = (<i16>(JMath.round(JMath.toDegrees(entry!.body!.getAngle()) % 360.0))); if (JThrowable.pending !== null) return; jo!.angle = jt; }; if (JThrowable.pending !== null) return;
            layer!.setPosition(entry!.x, entry!.y, layer!.getZP()); if (JThrowable.pending !== null) return;
            if (entry!.angle != anyType!.Angle_0()) { if (JThrowable.pending !== null) return;
                anyType!.setAngle_2(entry!.angle, layer); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            layer!.updateGDObject(elapsed); if (JThrowable.pending !== null) return;
            { const jo = entry; const jt = anyType!.Angle_0(); if (JThrowable.pending !== null) return; jo!.angle = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        const jiterable_7 = this.cameraTargets!.keySet(); if (JThrowable.pending !== null) return;
        const jiterator_7 = jiterable_7!.iterator()!;
        while (jiterator_7.hasNext()) {
            let camera: string | null = changetype<string | null>(jiterator_7.next());
            let target: GDGameLayer | null = changetype<GDGameLayer | null>(this.cameraTargets!.get(camera)); if (JThrowable.pending !== null) return;
            if (this.bodies!.containsKey(target) && !target!.isDestroyed()) { if (JThrowable.pending !== null) return;
                let focus: GDObject | null = target!.gdObject;
                let util: GDUtil | null = GDUtil.getInstance(); if (JThrowable.pending !== null) return;
                state!.centerWorldView(camera, focus!.X() + focus!.width / 2 - util!.SceneWindowWidth() / 2, focus!.Y() + focus!.height / 2 - util!.SceneWindowHeight() / 2); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.cameraTargets!.clear(); if (JThrowable.pending !== null) return;
    }
}

export class Config extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Config";
    }
    activationName: string | null = null;
    body: BodyDef | null = null;
    fixture: FixtureDef | null = null;
    anchors: JHashMap | null = null;
    circle: bool = false;
    width: f64 = 0.0;
    height: f64 = 0.0;
    offsetX: f64 = 0.0;
    offsetY: f64 = 0.0;
    draggable: bool = false;
    button: string | null = null;
    force: f64 = 0.0;
    frequency: f64 = 0.0;
    damping: f64 = 0.0;

    jfields_Config(): void {
        this.activationName = "";
        this.body = new BodyDef().jinit_BodyDef_0();
        this.fixture = new FixtureDef().jinit_FixtureDef_0();
        this.anchors = new JHashMap().jinit_JHashMap_0();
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

    jinit_Config_0(): Config {
        super.jinit_JObject_0();
        this.jfields_Config();
        return this;
    }
}

@global export class Entry extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Entry";
    }
    body: Body | null = null;
    config: Config | null = null;
    x: i32 = 0;
    y: i32 = 0;
    angle: i16 = 0;
    seen: i32 = 0;
    dragId: i32 = 0;
    dragPointer: i32 = 0;
    trackingContacts: bool = false;
    contacts: GDPhysicsContacts | null = null;

    jfields_Entry(): void {
        
        
        
        
        
        this.seen = 0;
        this.dragId = 0;
        this.dragPointer = GDInstructionState.NO_PHYSICS_POINTER;
        this.trackingContacts = false;
        this.contacts = new GDPhysicsContacts().jinit_GDPhysicsContacts_0();
    }
        

        jinit_Entry_3(body: Body | null, config: Config | null, anyType: GDObject | null): Entry {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Entry();
            this.body = body;
            this.config = config;
            { const jt = anyType!.X(); if (JThrowable.pending !== null) return this; this.x = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = anyType!.Y(); if (JThrowable.pending !== null) return this; this.y = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = anyType!.Angle_0(); if (JThrowable.pending !== null) return this; this.angle = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
}

// collision filtering, while a bounded impulse follows the requested relative pose.
@global export class Drive extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Drive";
    }
    offset: Vec2 | null = null;
    angle: f32 = 0.0;
    force: f32 = 0.0;
    torque: f32 = 0.0;
    correction: f32 = 0.0;

    jfields_Drive(): void {
        
        
        
        
        
    }
        

        jinit_Drive_2(data: GDInstruction | null, scale: f32): Drive {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Drive();
            { const jt = Vec2.of((<f32>(data!.n(3))) / scale, (<f32>(data!.n(4))) / scale); if (JThrowable.pending !== null) return this; this.offset = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = (<f32>(JMath.toRadians(data!.n(5)))); if (JThrowable.pending !== null) return this; this.angle = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = (<f32>(JMath.max(0, data!.n(6)))); if (JThrowable.pending !== null) return this; this.force = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = (<f32>(JMath.max(0, data!.n(7)))); if (JThrowable.pending !== null) return this; this.torque = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = (JString.length0(jsnp(data!.p(8))) == 0 ? (<f32>0.3) : (<f32>(JMath.max(0, JMath.min(1, data!.n(8)))))); if (JThrowable.pending !== null) return this; this.correction = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        step(joint: Joint | null, dt: f32): void {
            if (JThrowable.pending !== null) return;
            let a: Body | null = joint!.getBodyA(); if (JThrowable.pending !== null) return;
            let b: Body | null = joint!.getBodyB(); if (JThrowable.pending !== null) return;
            let target: Vec2 | null = a!.getWorldPoint(this.offset); if (JThrowable.pending !== null) return;
            let error: Vec2 | null = target!.sub(b!.getPosition()); if (JThrowable.pending !== null) return;
            let desired: Vec2 | null = jnp<Vec2 | null>(jnp<Vec2 | null>(error!.mulLocal(this.correction / dt)).addLocal(a!.getLinearVelocityFromWorldPoint(target))).subLocal(b!.getLinearVelocity()); if (JThrowable.pending !== null) return;
            let speed: f32 = desired!.normalize(); if (JThrowable.pending !== null) return;
            let arm: f32 = Vec2.cross(target!.sub(a!.getWorldCenter()), desired); if (JThrowable.pending !== null) return;
            let inverse: f32 = a!.m_invMass + b!.m_invMass + arm * arm * a!.m_invI;
            if (inverse > (<f32>0.0) && speed > (<f32>0.0)) {
                let impulse: Vec2 | null = desired!.mulLocal(JMath.min(this.force * dt, speed / inverse)); if (JThrowable.pending !== null) return;
                b!.applyLinearImpulse(impulse, b!.getWorldCenter()); if (JThrowable.pending !== null) return;
                a!.applyLinearImpulse(impulse!.negate(), target); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let angularInverse: f32 = a!.m_invI + b!.m_invI;
            if (angularInverse > (<f32>0.0)) {
                let delta: f32 = a!.getAngle() + (<f32>(this.angle)) - b!.getAngle(); if (JThrowable.pending !== null) return;
                let required: f32 = (delta * this.correction / dt + a!.getAngularVelocity() - b!.getAngularVelocity()) / angularInverse; if (JThrowable.pending !== null) return;
                let impulse: f32 = JMath.max(-this.torque * dt, JMath.min(this.torque * dt, required)); if (JThrowable.pending !== null) return;
                b!.applyAngularImpulse(impulse); if (JThrowable.pending !== null) return;
                a!.applyAngularImpulse(-impulse); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
}

