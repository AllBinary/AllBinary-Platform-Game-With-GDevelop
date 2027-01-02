namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDPhysicsWorld =
    [<DefaultValue(false)>] val mutable pool : GDPhysicsPool
    [<DefaultValue(false)>] val mutable world : World
    [<DefaultValue(false)>] val mutable fixed_ : Body
    [<DefaultValue(false)>] val mutable bodies : IdentityHashMap
    [<DefaultValue(false)>] val mutable contactQueries : ArrayList
    [<DefaultValue(false)>] val mutable joints : HashMap
    [<DefaultValue(false)>] val mutable cameraTargets : HashMap
    [<DefaultValue(false)>] val mutable templates : HashMap
    [<DefaultValue(false)>] val mutable sequence : int
    [<DefaultValue(false)>] val mutable scale : float32
    [<DefaultValue(false)>] val mutable rate : float
    [<DefaultValue(false)>] val mutable frame : int
    [<DefaultValue(false)>] val mutable drives : IdentityHashMap
    [<DefaultValue(false)>] val mutable inverseStep : float32
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPhysicsWorld.jclinitDone then
            GDPhysicsWorld.jclinitDone <- true
            GDPhysicsWorld.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDPhysicsWorld()
    member this.jfields_GDPhysicsWorld() : unit =
        this.pool <- (new GDPhysicsPool())
        this.world <- World.withPool(Vec2.of_(0.0f, 9.8f), this.pool)
        this.fixed_ <- this.world.createBody((new BodyDef()))
        this.bodies <- (new IdentityHashMap())
        this.contactQueries <- (new ArrayList())
        this.joints <- (new HashMap())
        this.cameraTargets <- (new HashMap())
        this.templates <- (new HashMap())
        this.scale <- 100.0f
        this.rate <- 1.0
        this.drives <- (new IdentityHashMap())
        this.inverseStep <- 60.0f
        ()
    
    member this.followCamera(name: string, layer: GDGameLayer) : unit =
        ignore (this.cameraTargets.put(name, layer))
        ()
    
    member this.timeScale() : float =
        this.rate
    
    member this.timeScale(rate: float) : unit =
        if rate >= (0.0) then
            this.rate <- rate
    
    member this.gravity(x: float, y: float) : unit =
        this.world.setGravity(Vec2.of_(float32 (x), float32 (y)))
        let jarr1 = JR.toArray(this.bodies.values())
        let mutable ji1 = 0
        while ji1 < jarr1.Length do
            let mutable entry : GDPhysicsWorld_Entry = (box (jarr1.[ji1]) :?> GDPhysicsWorld_Entry)
            ji1 <- ji1 + 1
            entry.body.setAwake(true)
    
    member this.ready() : bool =
        this.frame > 0
    
    member this.restorePlacement(layer: GDGameLayer) : unit =
        let mutable jflow = 0
        if not (this.bodies.containsKey(layer)) then
            jflow <- 1
        if jflow = 0 then
            let mutable entry : GDPhysicsWorld_Entry = (box (this.bodies.get(layer)) :?> GDPhysicsWorld_Entry)
            let mutable anyType : GDObject = layer.gdObject
            entry.x <- anyType.X()
            entry.y <- anyType.Y()
            entry.angle <- anyType.Angle()
            entry.body.setTransform(this.center(anyType), float32 (JMath.toRadians(float (entry.angle))))
            entry.body.setLinearVelocity((new Vec2()))
            entry.body.setAngularVelocity(0.0f)
            entry.body.setAwake(true)
        ()
    
    member this.begin_(scale: float, gravityX: float, gravityY: float) : unit =
        ignore (this.cameraTargets.clear())
        if this.frame = 0 then
            this.scale <- (if scale > (0.0) then float32 (scale) else 100.0f)
            this.world.setGravity(Vec2.of_(float32 (gravityX), float32 (gravityY)))
            this.world.setAutoClearForces(false)
        this.frame <- this.frame + 1
    
    member this.bind(layers: BasicArrayList, name: string, bodyType: string, shape: string, width: float, height: float, offsetX: float, offsetY: float, density: float, friction: float, restitution: float, gravityScale: float, linearDamping: float, angularDamping: float, fixedRotation: bool, bullet: bool, canSleep: bool, category: int, mask: int, draggable: bool, button: string, force: float, frequency: float, damping: float) : unit =
        let mutable jflow = 0
        if not (this.templates.containsKey(name)) then
            let mutable config : Config = (new Config())
            config.body.type_ <- (if JString.equals("Static", bodyType) then BodyType.STATIC else (if JString.equals("Kinematic", bodyType) then BodyType.KINEMATIC else BodyType.DYNAMIC))
            config.body.bullet <- bullet
            config.body.fixedRotation <- fixedRotation
            config.body.allowSleep <- canSleep
            config.body.gravityScale <- float32 (gravityScale)
            config.body.linearDamping <- float32 (linearDamping)
            config.body.angularDamping <- float32 (angularDamping)
            config.fixture.filter.categoryBits <- category
            config.fixture.filter.maskBits <- mask
            config.fixture.density <- float32 (JMath.max(0.0, density))
            config.fixture.friction <- float32 (JMath.max(0.0, friction))
            config.fixture.restitution <- float32 (JMath.max(0.0, restitution))
            config.circle <- JString.equals("Circle", shape)
            config.width <- width
            config.height <- height
            config.offsetX <- offsetX
            config.offsetY <- offsetY
            config.draggable <- draggable
            config.button <- button
            config.force <- force
            config.frequency <- frequency
            config.damping <- damping
            ignore (this.templates.put(name, config))
        let mutable i : int = 0
        while jflow = 0 && (i < layers.size()) do
            let mutable layer : GDGameLayer = (box (layers.get(i)) :?> GDGameLayer)
            if layer.isDestroyed() then
                jflow <- 200002
            if jflow = 0 then
                let mutable entry : GDPhysicsWorld_Entry = this.attach(layer, name)
                let mutable anyType : GDObject = layer.gdObject
                entry.seen <- this.frame
                if ((entry.x <> anyType.X()) || (entry.y <> anyType.Y())) || ((int (entry.angle)) <> (int (anyType.Angle()))) then
                    entry.body.setTransform(this.center(anyType), float32 (JMath.toRadians(float (anyType.Angle()))))
                    entry.body.setAwake(true)
            if jflow = 200002 then jflow <- 0
            if jflow = 0 then i <- i + 1
        if jflow = 100002 then jflow <- 0
    
    member this.configureActivation(anyType: string, behavior: string) : unit =
        ((box (this.templates.get(anyType)) :?> Config)).activationName <- behavior
    
    member this.anchor(anyType: string, point: string, x: float, y: float) : unit =
        if this.frame = 1 then
            ignore (((box (this.templates.get(anyType)) :?> Config)).anchors.put(point, Vec2.of_(float32 (x), float32 (y))))
    
    member this.hasAnchor(layer: GDGameLayer, name: string) : bool =
        this.bodies.containsKey(layer) && ((((box (this.bodies.get(layer)) :?> GDPhysicsWorld_Entry)).config.anchors.containsKey(name) || JString.equalsIgnoreCase("Centre", name)) || JString.equalsIgnoreCase("Center", name))
    
    member this.anchorValue(layer: GDGameLayer, name: string, horizontal: bool) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable entry : GDPhysicsWorld_Entry = (box (this.bodies.get(layer)) :?> GDPhysicsWorld_Entry)
        let mutable anyType : GDObject = layer.gdObject
        if not (entry.config.anchors.containsKey(name)) then
            jret <- float ((if horizontal then anyType.CenterX() else anyType.CenterY()))
            jflow <- 1
        if jflow = 0 then
            let mutable point : Vec2 = (box (entry.config.anchors.get(name)) :?> Vec2)
            let mutable local : Vec2 = this.point(((float (point.x * JMath.abs(anyType.scaleX))) - ((float (anyType.width)) * 0.5)), ((float (point.y * JMath.abs(anyType.scaleY))) - ((float (anyType.height)) * 0.5)))
            let mutable worldPoint : Vec2 = entry.body.getWorldPoint(local)
            jret <- float (this.scale * ((if horizontal then worldPoint.x else worldPoint.y)))
            jflow <- 1
        jret
    
    member this.point(x: float, y: float) : Vec2 =
        Vec2.of_(float32 ((x / (float (this.scale)))), float32 ((y / (float (this.scale)))))
    
    member this.center(anyType: GDObject) : Vec2 =
        this.point(((float (anyType.X())) + ((float (anyType.width)) * 0.5)), ((float (anyType.Y())) + ((float (anyType.height)) * 0.5)))
    
    member this.attach(layer: GDGameLayer, name: string) : GDPhysicsWorld_Entry =
        let mutable jflow = 0
        let mutable jret : GDPhysicsWorld_Entry = Unchecked.defaultof<GDPhysicsWorld_Entry>
        if this.bodies.containsKey(layer) then
            jret <- (box (this.bodies.get(layer)) :?> GDPhysicsWorld_Entry)
            jflow <- 1
        if jflow = 0 then
            let mutable config : Config = (box (this.templates.get(name)) :?> Config)
            if (JR.same(config, null)) then
                raise ((new JIllegalStateException((JR.nn("Missing Physics2 definition ") + JR.nn(name)))))
            let mutable anyType : GDObject = layer.gdObject
            ignore (config.body.position.set(this.center(anyType)))
            config.body.angle <- float32 (JMath.toRadians(float (anyType.Angle())))
            let mutable body : Body = this.world.createBody(config.body)
            if config.circle then
                let mutable circle : CircleShape = (new CircleShape())
                ignore (circle.m_p.set(this.point(config.offsetX, config.offsetY)))
                let mutable radius : float = (if config.width > (0.0) then config.width else (float ((anyType.width + anyType.height))) * 0.25)
                circle.m_radius <- float32 ((JMath.max(0.1, radius) / (float (this.scale))))
                config.fixture.shape <- circle
            else
                let mutable rectangle : PolygonShape = (new PolygonShape())
                let mutable w : float = (if config.width > (0.0) then config.width else float (anyType.width))
                let mutable h : float = (if config.height > (0.0) then config.height else float (anyType.height))
                rectangle.setAsOrientedBox(float32 (((JMath.max(0.1, w) * 0.5) / (float (this.scale)))), float32 (((JMath.max(0.1, h) * 0.5) / (float (this.scale)))), this.point(config.offsetX, config.offsetY), 0.0f)
                config.fixture.shape <- rectangle
            ignore (body.createFixture(config.fixture))
            let mutable entry : GDPhysicsWorld_Entry = (new GDPhysicsWorld_Entry(body, config, anyType))
            entry.seen <- this.frame
            ignore (this.bodies.put(layer, entry))
            jret <- entry
            jflow <- 1
        jret
    
    member this.connect(type_: string, first: GDGameLayer, second: GDGameLayer, data: GDInstruction) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if (JR.same(first, second)) then
            jret <- 0
            jflow <- 1
        if jflow = 0 then
            let mutable a : Body = this.body(first)
            let mutable b : Body = this.body(second)
            if JString.equals(type_, "Physics2::AddMotorJoint") then
                let mutable link : FrictionJointDef = (new FrictionJointDef())
                link.bodyA <- a
                link.bodyB <- b
                link.collideConnected <- GDPhysicsJoints.enabled(data.p(9))
                let mutable drive : Drive = (new Drive(data, this.scale))
                let mutable handle : Joint = this.world.createJoint(link)
                ignore (this.drives.put(handle, drive))
                jret <- this.add(handle)
                jflow <- 1
            if jflow = 0 then
                jret <- this.add(this.world.createJoint(GDPhysicsJoints.create(type_, a, b, data, this.scale)))
                jflow <- 1
        jret
    
    member this.gear(data: GDInstruction) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let mutable first : Joint = (box (this.joints.get(Integer.valueOf(JR.d2i(float (data.n(2)))))) :?> Joint)
        let mutable second : Joint = (box (this.joints.get(Integer.valueOf(JR.d2i(float (data.n(3)))))) :?> Joint)
        if (((JR.same(first, second))) || (not ((((box (first) :? RevoluteJoint)) || ((box (first) :? PrismaticJoint)))))) || (not ((((box (second) :? RevoluteJoint)) || ((box (second) :? PrismaticJoint))))) then
            jret <- 0
            jflow <- 1
        if jflow = 0 then
            let mutable gear : GearJointDef = (new GearJointDef())
            gear.joint1 <- first
            gear.joint2 <- second
            gear.bodyA <- first.getBodyB()
            gear.bodyB <- second.getBodyB()
            gear.ratio <- (if JString.length(data.p(4)) = 0 then 1.0f else float32 (data.n(4)))
            gear.collideConnected <- GDPhysicsJoints.enabled(data.p(5))
            jret <- this.add(this.world.createJoint(gear))
            jflow <- 1
        jret
    
    member this.sleeping(layer: GDGameLayer) : bool =
        this.bodies.containsKey(layer) && (not (this.body(layer).isAwake()))
    
    member this.firstJointBody(layer: GDGameLayer, id_: int) : bool =
        (this.joints.containsKey(Integer.valueOf(id_)) && this.bodies.containsKey(layer)) && ((JR.same(((box (this.joints.get(Integer.valueOf(id_))) :?> Joint)).getBodyA(), this.body(layer))))
    
    member this.changeGravityY(data: GDInstruction) : unit =
        this.gravity(float (this.world.getGravity().x), data.speedValue(float (this.world.getGravity().y), 2))
        ()
    
    member this.jointValue(property: string, id_: int) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        let mutable joint : Joint = (box (this.joints.get(Integer.valueOf(id_))) :?> Joint)
        if this.drives.containsKey(joint) then
            let mutable drive : Drive = (box (this.drives.get(joint)) :?> Drive)
            if JString.equals("MotorJointOffsetX", property) then
                jret <- float (drive.offset.x * this.scale)
                jflow <- 1
            if jflow = 0 then
                if JString.equals("MotorJointOffsetY", property) then
                    jret <- float (drive.offset.y * this.scale)
                    jflow <- 1
                if jflow = 0 then
                    if JString.equals("MotorJointAngularOffset", property) then
                        jret <- JMath.toDegrees(float (drive.angle))
                        jflow <- 1
                    if jflow = 0 then
                        if JString.equals("MotorJointMaxForce", property) then
                            jret <- float (drive.force)
                            jflow <- 1
                        if jflow = 0 then
                            if JString.equals("MotorJointMaxTorque", property) then
                                jret <- float (drive.torque)
                                jflow <- 1
                            if jflow = 0 then
                                if JString.equals("MotorJointCorrectionFactor", property) then
                                    jret <- float (drive.correction)
                                    jflow <- 1
                                if jflow = 0 then
                                    jret <- 0.0
                                    jflow <- 1
        if jflow = 0 then
            jret <- GDPhysicsJointSettings.read(this.joints, joint, property, this.scale, this.inverseStep)
            jflow <- 1
        jret
    
    member this.adjustJoint(type_: string, data: GDInstruction) : unit =
        let mutable jflow = 0
        let mutable id_ : int = JR.d2i(float (data.n(2)))
        if not (this.joints.containsKey(Integer.valueOf(id_))) then
            jflow <- 1
        if jflow = 0 then
            let mutable joint : Joint = (box (this.joints.get(Integer.valueOf(id_))) :?> Joint)
            let mutable property : string = JString.substring(type_, JString.length("Physics2::"))
            joint.getBodyA().setAwake(true)
            joint.getBodyB().setAwake(true)
            if JString.startsWith(property, "Enable") then
                let mutable enabled : bool = GDPhysicsJoints.enabled(data.p(3))
                if (box (joint) :? RevoluteJoint) then
                    if JString.equals(property, "EnableRevoluteJointLimits") then
                        ((box (joint) :?> RevoluteJoint)).enableLimit(enabled)
                    elif JString.equals(property, "EnableRevoluteJointMotor") then
                        ((box (joint) :?> RevoluteJoint)).enableMotor(enabled)
                elif (box (joint) :? PrismaticJoint) then
                    if JString.equals(property, "EnablePrismaticJointLimits") then
                        ((box (joint) :?> PrismaticJoint)).enableLimit(enabled)
                    elif JString.equals(property, "EnablePrismaticJointMotor") then
                        ((box (joint) :?> PrismaticJoint)).enableMotor(enabled)
                elif ((box (joint) :? WheelJoint)) && JString.equals(property, "EnableWheelJointMotor") then
                    ((box (joint) :?> WheelJoint)).enableMotor(enabled)
            elif JString.equals(property, "RevoluteJointLimits") && ((box (joint) :? RevoluteJoint)) then
                let mutable lower : float32 = float32 (JMath.toRadians(data.n(3)))
                let mutable upper : float32 = float32 (JMath.toRadians(data.n(4)))
                if lower <= upper then
                    ((box (joint) :?> RevoluteJoint)).setLimits(lower, upper)
            elif JString.equals(property, "PrismaticJointLimits") && ((box (joint) :? PrismaticJoint)) then
                let mutable lower : float32 = float32 (data.n(3)) / this.scale
                let mutable upper : float32 = float32 (data.n(4)) / this.scale
                if lower <= upper then
                    ((box (joint) :?> PrismaticJoint)).setLimits(lower, upper)
            elif this.drives.containsKey(joint) then
                let mutable drive : Drive = (box (this.drives.get(joint)) :?> Drive)
                if JString.equals(property, "MotorJointOffset") then
                    ignore (drive.offset.setXY((float32 (data.n(3)) / this.scale), (float32 (data.n(4)) / this.scale)))
                else
                    let mutable value : float32 = float32 (data.speedValue(this.jointValue(property, id_), 3))
                    if JString.equals(property, "MotorJointMaxForce") && (value >= (0.0f)) then
                        drive.force <- value
                    elif JString.equals(property, "MotorJointMaxTorque") && (value >= (0.0f)) then
                        drive.torque <- value
                    elif (JString.equals(property, "MotorJointCorrectionFactor") && (value >= (0.0f))) && (value <= (1.0f)) then
                        drive.correction <- value
                    elif JString.equals(property, "MotorJointAngularOffset") then
                        drive.angle <- float32 (JMath.toRadians(float (value)))
            else
                GDPhysicsJointSettings.update(joint, property, data.speedValue(this.jointValue(property, id_), 3), this.scale)
    
    member this.add(joint: Joint) : int =
        let mutable id_ : int = (this.sequence <- this.sequence + 1; this.sequence)
        ignore (this.joints.put(Integer.valueOf(id_), joint))
        joint.getBodyB().setAwake(true)
        id_
    
    member this.mouse(layer: GDGameLayer, x: float, y: float, force: float, frequency: float, damping: float) : int =
        let mutable joint : MouseJointDef = (new MouseJointDef())
        joint.bodyA <- this.fixed_
        joint.bodyB <- this.attach(layer, layer.gdObject.name).body
        ignore (joint.target.set(this.point(x, y)))
        joint.maxForce <- float32 (JMath.max(0.0, force))
        joint.frequencyHz <- (if frequency > (0.0) then float32 (frequency) else 1.0f)
        joint.dampingRatio <- float32 (JMath.max(0.0, damping))
        this.add(this.world.createJoint(joint))
    
    member this.target(id_: int, x: float, y: float) : unit =
        if (box ((box (this.joints.get(Integer.valueOf(id_))) :?> Joint)) :? MouseJoint) then
            ((box (this.joints.get(Integer.valueOf(id_))) :?> MouseJoint)).setTarget(this.point(x, y))
    
    member this.remove(id_: int) : unit =
        if this.joints.containsKey(Integer.valueOf(id_)) then
            let mutable joint : Joint = (box (this.joints.remove(Integer.valueOf(id_))) :?> Joint)
            ignore (this.drives.remove(joint))
            this.world.destroyJoint(joint)
    
    member this.pivot(layer: GDGameLayer, x: float, y: float, limit: bool, reference: float, lower: float, upper: float, motor: bool, speed: float, torque: float) : int =
        let mutable joint : RevoluteJointDef = (new RevoluteJointDef())
        joint.initialize(this.fixed_, this.attach(layer, layer.gdObject.name).body, this.point(x, y))
        joint.referenceAngle <- float32 (JMath.toRadians(reference))
        joint.enableLimit <- limit
        joint.lowerAngle <- float32 (JMath.toRadians(lower))
        joint.upperAngle <- float32 (JMath.toRadians(upper))
        joint.enableMotor <- motor
        joint.motorSpeed <- float32 (JMath.toRadians(speed))
        joint.maxMotorTorque <- float32 (torque)
        this.add(this.world.createJoint(joint))
    
    member this.reactionForce(id_: int) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if not (this.joints.containsKey(Integer.valueOf(id_))) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            let mutable force : Vec2 = (new Vec2())
            ((box (this.joints.get(Integer.valueOf(id_))) :?> Joint)).getReactionForce(60.0f, force)
            jret <- float (force.length())
            jflow <- 1
        jret
    
    member this.body(layer: GDGameLayer) : Body =
        this.attach(layer, layer.gdObject.name).body
    
    member this.stationary(layer: GDGameLayer) : bool =
        (JR.same(this.body(layer).getType(), BodyType.STATIC))
    
    member this.stationaryMode(layer: GDGameLayer) : unit =
        this.body(layer).setType(BodyType.STATIC)
        ()
    
    member this.fixedRotation(layer: GDGameLayer, fixed_: bool) : unit =
        let mutable body : Body = this.body(layer)
        if body.isFixedRotation() <> fixed_ then
            if fixed_ then
                body.setAngularVelocity(0.0f)
            body.setFixedRotation(fixed_)
            body.setAwake(true)
    
    member this.resizeCircle(layer: GDGameLayer, diameter: int) : unit =
        let mutable jflow = 0
        let mutable entry : GDPhysicsWorld_Entry = (box (this.bodies.get(layer)) :?> GDPhysicsWorld_Entry)
        if ((JR.same(entry, null))) || (not (entry.config.circle)) then
            jflow <- 1
        if jflow = 0 then
            let mutable circle : CircleShape = (new CircleShape())
            ignore (circle.m_p.set(this.point(entry.config.offsetX, entry.config.offsetY)))
            circle.m_radius <- float32 ((JMath.max(0.1, ((float (diameter)) * 0.5)) / (float (this.scale))))
            entry.config.fixture.shape <- circle
            entry.body.destroyFixture(entry.body.getFixtureList())
            ignore (entry.body.createFixture(entry.config.fixture))
            entry.body.setTransform(this.center(layer.gdObject), entry.body.getAngle())
        ()
    
    member this.velocity(layer: GDGameLayer, velocityX: bool) : float =
        let mutable v : Vec2 = this.body(layer).getLinearVelocity()
        float (((if velocityX then v.x else v.y)) * this.scale)
    
    member this.velocity(layer: GDGameLayer, x: float, y: float) : unit =
        let mutable body : Body = this.body(layer)
        body.setLinearVelocity(this.point(x, y))
        body.setAwake(true)
        ()
    
    member this.damping(layer: GDGameLayer) : float =
        float (this.body(layer).getLinearDamping())
    
    member this.damping(layer: GDGameLayer, value: float) : unit =
        this.body(layer).setLinearDamping(float32 (JMath.max(0.0, value)))
        ()
    
    member this.torque(layer: GDGameLayer, value: float) : unit =
        this.body(layer).applyTorque(float32 (value))
        ()
    
    member this.dragging(layer: GDGameLayer) : bool =
        this.bodies.containsKey(layer) && (((box (this.bodies.get(layer)) :?> GDPhysicsWorld_Entry)).dragId > 0)
    
    member this.release(layer: GDGameLayer) : unit =
        if this.dragging(layer) then
            let mutable entry : GDPhysicsWorld_Entry = (box (this.bodies.get(layer)) :?> GDPhysicsWorld_Entry)
            this.remove(entry.dragId)
            entry.dragId <- 0
    
    member this.dragButton(layer: GDGameLayer, name: string) : unit =
        if this.bodies.containsKey(layer) then
            ((box (this.bodies.get(layer)) :?> GDPhysicsWorld_Entry)).config.button <- name
    
    member this.dragSetting(layer: GDGameLayer, property: string, value: float) : unit =
        let mutable jflow = 0
        if not (this.bodies.containsKey(layer)) then
            jflow <- 1
        if jflow = 0 then
            let mutable config : Config = ((box (this.bodies.get(layer)) :?> GDPhysicsWorld_Entry)).config
            if JString.equals("SetMaxForce", property) then
                config.force <- value
            if JString.equals("SetFrequency", property) then
                config.frequency <- value
            if JString.equals("SetDamping", property) then
                config.damping <- value
    
    member this.mass(layer: GDGameLayer) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if (not (this.bodies.containsKey(layer))) && (not (this.templates.containsKey(layer.gdObject.name))) then
            jret <- 0.0
            jflow <- 1
        if jflow = 0 then
            let mutable body : Body = this.body(layer)
            body.setAwake(true)
            jret <- float (body.getMass())
            jflow <- 1
        jret
    
    member this.massCenter(layer: GDGameLayer, horizontal: bool) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if (not (this.bodies.containsKey(layer))) && (not (this.templates.containsKey(layer.gdObject.name))) then
            jret <- float ((if horizontal then layer.gdObject.CenterX() else layer.gdObject.CenterY()))
            jflow <- 1
        if jflow = 0 then
            let mutable center : Vec2 = this.body(layer).getWorldCenter()
            jret <- float (((if horizontal then center.x else center.y)) * this.scale)
            jflow <- 1
        jret
    
    member this.impulseToward(layer: GDGameLayer, magnitude: float, x: float, y: float, px: float, py: float) : unit =
        let mutable position : Vec2 = this.body(layer).getPosition()
        let mutable angle : float = JMath.atan2(((y / (float (this.scale))) - (float (position.y))), ((x / (float (this.scale))) - (float (position.x))))
        this.impulseAt(layer, (magnitude * JMath.cos(angle)), (magnitude * JMath.sin(angle)), px, py)
        ()
    
    member this.impulseAt(layer: GDGameLayer, x: float, y: float, px: float, py: float) : unit =
        this.body(layer).applyLinearImpulse(Vec2.of_(float32 (x), float32 (y)), this.point(px, py))
        ()
    
    member this.forceAt(layer: GDGameLayer, x: float, y: float, px: float, py: float) : unit =
        this.body(layer).applyForce(Vec2.of_(float32 (x), float32 (y)), this.point(px, py))
        ()
    
    member this.dynamic(layer: GDGameLayer) : unit =
        this.attach(layer, layer.gdObject.name).body.setType(BodyType.DYNAMIC)
        ()
    
    member this.force(layer: GDGameLayer, strength: float, x: float, y: float, px: float, py: float) : unit =
        let mutable body : Body = this.attach(layer, layer.gdObject.name).body
        let mutable direction : Vec2 = this.point(x, y).sub(body.getPosition())
        if direction.normalize() > (0.0f) then
            body.applyForce(direction.mulLocal(float32 (strength)), this.point(px, py))
    
    member this.touching(layer: GDGameLayer, others: ArrayList, started: bool) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jarr3 = JR.toArray(others)
        let mutable ji3 = 0
        while jflow = 0 && (ji3 < jarr3.Length) do
            let mutable other : GDGameLayer = (box (jarr3.[ji3]) :?> GDGameLayer)
            ji3 <- ji3 + 1
            if this.touching(layer, other, started) then
                jret <- true
                jflow <- 1
            if jflow = 200003 then jflow <- 0
        if jflow = 100003 then jflow <- 0
        if jflow = 0 then
            jret <- false
            jflow <- 1
        jret
    
    member this.touching(layer: GDGameLayer, other: GDGameLayer, started: bool) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if not (this.bodies.containsKey(layer)) then
            jret <- false
            jflow <- 1
        if jflow = 0 then
            let mutable entry : GDPhysicsWorld_Entry = (box (this.bodies.get(layer)) :?> GDPhysicsWorld_Entry)
            if not (entry.trackingContacts) then
                entry.trackingContacts <- true
                entry.contacts.sample(entry.body)
            jret <- this.bodies.containsKey(other) && entry.contacts.touching(((box (this.bodies.get(other)) :?> GDPhysicsWorld_Entry)).body, started)
            jflow <- 1
        jret
    
    member this.step(state: GDInstructionState, elapsed: int64) : unit =
        let mutable jflow = 0
        ignore (this.contactQueries.clear())
        let mutable it : Iterator = this.bodies.keySet().iterator()
        while jflow = 0 && (it.hasNext()) do
            let mutable layer : GDGameLayer = (box (it.next()) :?> GDGameLayer)
            let mutable entry : GDPhysicsWorld_Entry = (box (this.bodies.get(layer)) :?> GDPhysicsWorld_Entry)
            if (entry.seen = this.frame) && (not (layer.isDestroyed())) then
                let mutable anyType : GDObject = layer.gdObject
                let mutable moved : bool = ((entry.x <> anyType.X()) || (entry.y <> anyType.Y())) && (state.eventForces.speed(layer) > (0.0))
                if moved || ((int (entry.angle)) <> (int (anyType.Angle()))) then
                    let mutable position : Vec2 = (if moved then this.center(anyType) else entry.body.getPosition())
                    entry.body.setTransform(position, float32 (JMath.toRadians(float (anyType.Angle()))))
                    entry.body.setAwake(true)
            if (entry.seen <> this.frame) || layer.isDestroyed() then
                let mutable joints : Iterator = this.joints.values().iterator()
                while joints.hasNext() do
                    let mutable joint : Joint = (box (joints.next()) :?> Joint)
                    if ((JR.same(joint.getBodyB(), entry.body))) || ((JR.same(joint.getBodyA(), entry.body))) then
                        ignore (this.drives.remove(joint))
                        ignore (joints.remove())
                this.world.destroyBody(entry.body)
                it.remove()
                jflow <- 200004
            if jflow = 0 then
                let mutable config : Config = entry.config
                if JString.length(config.activationName) > 0 then
                    let mutable active : bool = state.enabled(layer, config.activationName)
                    if entry.body.isActive() <> active then
                        if active then
                            entry.body.setTransform(this.center(layer.gdObject), float32 (JMath.toRadians(float (layer.gdObject.Angle()))))
                            entry.body.setAwake(true)
                        entry.body.setActive(active)
                    if not (active) then
                        if entry.dragId > 0 then
                            this.remove(entry.dragId)
                            entry.dragId <- 0
                        entry.contacts.begin_(entry.body)
                        jflow <- 200004
                if jflow = 0 then
                    if entry.trackingContacts then
                        ignore (this.contactQueries.add(entry))
                    if not (config.draggable) then
                        jflow <- 200004
                    if jflow = 0 then
                        if ((entry.dragId = 0) && state.touchStarted) && state.pointerDown(config.button) then
                            entry.dragPointer <- state.physicsPress(layer)
                            if entry.dragPointer <> GDInstructionState.NO_PHYSICS_POINTER then
                                entry.dragId <- this.mouse(layer, state.physicsPointer(layer, entry.dragPointer, true, true), state.physicsPointer(layer, entry.dragPointer, true, false), config.force, config.frequency, config.damping)
                        if entry.dragId > 0 then
                            if state.pointerDown(config.button) && state.physicsHeld(entry.dragPointer) then
                                this.target(entry.dragId, state.physicsPointer(layer, entry.dragPointer, false, true), state.physicsPointer(layer, entry.dragPointer, false, false))
                            else
                                this.remove(entry.dragId)
                                entry.dragId <- 0
            if jflow = 200004 then jflow <- 0
        if jflow = 100004 then jflow <- 0
        if jflow = 0 then
            if elapsed <= (0L) then
                jflow <- 1
            if jflow = 0 then
                if this.rate = (0.0) then
                    this.world.clearForces()
                    jflow <- 1
                if jflow = 0 then
                    let mutable seconds : float32 = float32 ((((float (JMath.min(100L, elapsed))) * this.rate) / (1000.0)))
                    let jarr6 = JR.toArray(this.contactQueries)
                    let mutable ji6 = 0
                    while ji6 < jarr6.Length do
                        let mutable entry : GDPhysicsWorld_Entry = (box (jarr6.[ji6]) :?> GDPhysicsWorld_Entry)
                        ji6 <- ji6 + 1
                        entry.contacts.begin_(entry.body)
                    let mutable steps : int = JMath.min(60, JMath.max(1, JR.d2i(float (JMath.ceil(float (seconds * (60.0f)))))))
                    let mutable frameIndex : int = 0
                    while frameIndex < steps do
                        if not (this.drives.isEmpty()) then
                            let jarr8 = JR.toArray(this.drives.keySet())
                            let mutable ji8 = 0
                            while ji8 < jarr8.Length do
                                let mutable joint : Joint = (box (jarr8.[ji8]) :?> Joint)
                                ji8 <- ji8 + 1
                                ((box (this.drives.get(joint)) :?> Drive)).step(joint, (seconds / (float32 (steps))))
                        if seconds > (0.0f) then
                            this.inverseStep <- (float32 (steps)) / seconds
                        this.pool.step(this.world, (seconds / (float32 (steps))), 8, 4)
                        let jarr9 = JR.toArray(this.contactQueries)
                        let mutable ji9 = 0
                        while ji9 < jarr9.Length do
                            let mutable entry : GDPhysicsWorld_Entry = (box (jarr9.[ji9]) :?> GDPhysicsWorld_Entry)
                            ji9 <- ji9 + 1
                            entry.contacts.sample(entry.body)
                        frameIndex <- frameIndex + 1
                    this.world.clearForces()
                    let jarr10 = JR.toArray(this.bodies.keySet())
                    let mutable ji10 = 0
                    while jflow = 0 && (ji10 < jarr10.Length) do
                        let mutable layer : GDGameLayer = (box (jarr10.[ji10]) :?> GDGameLayer)
                        ji10 <- ji10 + 1
                        let mutable entry : GDPhysicsWorld_Entry = (box (this.bodies.get(layer)) :?> GDPhysicsWorld_Entry)
                        if (not (entry.body.isActive())) || ((JR.same(entry.body.getType(), BodyType.STATIC))) then
                            jflow <- 200010
                        if jflow = 0 then
                            let mutable anyType : GDObject = layer.gdObject
                            let mutable position : Vec2 = entry.body.getPosition()
                            entry.x <- JMath.round(((position.x * this.scale) - ((float32 (anyType.width)) * 0.5f)))
                            entry.y <- JMath.round(((position.y * this.scale) - ((float32 (anyType.height)) * 0.5f)))
                            entry.angle <- int16 (JMath.round((JMath.toDegrees(float (entry.body.getAngle())) % (360.0))))
                            layer.setPosition(entry.x, entry.y, layer.getZP())
                            if (int (entry.angle)) <> (int (anyType.Angle())) then
                                anyType.setAngle(entry.angle, layer)
                            layer.updateGDObject(elapsed)
                            entry.angle <- anyType.Angle()
                        if jflow = 200010 then jflow <- 0
                    if jflow = 100010 then jflow <- 0
                    if jflow = 0 then
                        let jarr11 = JR.toArray(this.cameraTargets.keySet())
                        let mutable ji11 = 0
                        while ji11 < jarr11.Length do
                            let mutable camera : string = (box (jarr11.[ji11]) :?> string)
                            ji11 <- ji11 + 1
                            let mutable target : GDGameLayer = (box (this.cameraTargets.get(camera)) :?> GDGameLayer)
                            if this.bodies.containsKey(target) && (not (target.isDestroyed())) then
                                let mutable focus : GDObject = target.gdObject
                                let mutable util : GDUtil = GDUtil.getInstance()
                                state.centerWorldView(camera, ((focus.X() + (focus.width / 2)) - (util.SceneWindowWidth() / 2)), ((focus.Y() + (focus.height / 2)) - (util.SceneWindowHeight() / 2)))
                        ignore (this.cameraTargets.clear())
        ()


[<AllowNullLiteral>]
type Config =
    [<DefaultValue(false)>] val mutable activationName : string
    [<DefaultValue(false)>] val mutable body : BodyDef
    [<DefaultValue(false)>] val mutable fixture : FixtureDef
    [<DefaultValue(false)>] val mutable anchors : HashMap
    [<DefaultValue(false)>] val mutable circle : bool
    [<DefaultValue(false)>] val mutable width : float
    [<DefaultValue(false)>] val mutable height : float
    [<DefaultValue(false)>] val mutable offsetX : float
    [<DefaultValue(false)>] val mutable offsetY : float
    [<DefaultValue(false)>] val mutable draggable : bool
    [<DefaultValue(false)>] val mutable button : string
    [<DefaultValue(false)>] val mutable force : float
    [<DefaultValue(false)>] val mutable frequency : float
    [<DefaultValue(false)>] val mutable damping : float
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Config.jclinitDone then
            Config.jclinitDone <- true
            Config.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_Config()
    member this.jfields_Config() : unit =
        this.activationName <- ""
        this.body <- (new BodyDef())
        this.fixture <- (new FixtureDef())
        this.anchors <- (new HashMap())
        this.button <- "Left"
        ()


[<AllowNullLiteral>]
type GDPhysicsWorld_Entry =
    [<DefaultValue(false)>] val mutable body : Body
    [<DefaultValue(false)>] val mutable config : Config
    [<DefaultValue(false)>] val mutable x : int
    [<DefaultValue(false)>] val mutable y : int
    [<DefaultValue(false)>] val mutable angle : int16
    [<DefaultValue(false)>] val mutable seen : int
    [<DefaultValue(false)>] val mutable dragId : int
    [<DefaultValue(false)>] val mutable dragPointer : int
    [<DefaultValue(false)>] val mutable trackingContacts : bool
    [<DefaultValue(false)>] val mutable contacts : GDPhysicsContacts
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPhysicsWorld_Entry.jclinitDone then
            GDPhysicsWorld_Entry.jclinitDone <- true
            GDPhysicsWorld_Entry.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_GDPhysicsWorld_Entry() : unit =
        this.dragPointer <- GDInstructionState.NO_PHYSICS_POINTER
        this.contacts <- (new GDPhysicsContacts())
        ()
    
    new (body: Body, config: Config, anyType: GDObject) as this =
        {  }
        then
            this.jfields_GDPhysicsWorld_Entry()
            this.jctor1(body, config, anyType)
    member this.jctor1(body: Body, config: Config, anyType: GDObject) : unit =
        this.body <- body
        this.config <- config
        this.x <- anyType.X()
        this.y <- anyType.Y()
        this.angle <- anyType.Angle()
        ()


[<AllowNullLiteral>]
type Drive =
    [<DefaultValue(false)>] val mutable offset : Vec2
    [<DefaultValue(false)>] val mutable angle : float32
    [<DefaultValue(false)>] val mutable force : float32
    [<DefaultValue(false)>] val mutable torque : float32
    [<DefaultValue(false)>] val mutable correction : float32
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not Drive.jclinitDone then
            Drive.jclinitDone <- true
            Drive.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (data: GDInstruction, scale: float32) as this =
        {  }
        then
            this.jctor1(data, scale)
    member this.jctor1(data: GDInstruction, scale: float32) : unit =
        this.offset <- Vec2.of_((float32 (data.n(3)) / scale), (float32 (data.n(4)) / scale))
        this.angle <- float32 (JMath.toRadians(data.n(5)))
        this.force <- float32 (JMath.max(0.0, data.n(6)))
        this.torque <- float32 (JMath.max(0.0, data.n(7)))
        this.correction <- (if JString.length(data.p(8)) = 0 then 0.3f else float32 (JMath.max(0.0, JMath.min(1.0, data.n(8)))))
        ()
    
    member this.step(joint: Joint, dt: float32) : unit =
        let mutable a : Body = joint.getBodyA()
        let mutable b : Body = joint.getBodyB()
        let mutable target : Vec2 = a.getWorldPoint(this.offset)
        let mutable error : Vec2 = target.sub(b.getPosition())
        let mutable desired : Vec2 = error.mulLocal((this.correction / dt)).addLocal(a.getLinearVelocityFromWorldPoint(target)).subLocal(b.getLinearVelocity())
        let mutable speed : float32 = desired.normalize()
        let mutable arm : float32 = Vec2.cross(target.sub(a.getWorldCenter()), desired)
        let mutable inverse : float32 = (a.m_invMass + b.m_invMass) + ((arm * arm) * a.m_invI)
        if (inverse > (0.0f)) && (speed > (0.0f)) then
            let mutable impulse : Vec2 = desired.mulLocal(JMath.min((this.force * dt), (speed / inverse)))
            b.applyLinearImpulse(impulse, b.getWorldCenter())
            a.applyLinearImpulse(impulse.negate(), target)
        let mutable angularInverse : float32 = a.m_invI + b.m_invI
        if angularInverse > (0.0f) then
            let mutable delta : float32 = (a.getAngle() + this.angle) - b.getAngle()
            let mutable required : float32 = ((((delta * this.correction) / dt) + a.getAngularVelocity()) - b.getAngularVelocity()) / angularInverse
            let mutable impulse : float32 = JMath.max(((-(this.torque)) * dt), JMath.min((this.torque * dt), required))
            b.applyAngularImpulse(impulse)
            a.applyAngularImpulse(-(impulse))


