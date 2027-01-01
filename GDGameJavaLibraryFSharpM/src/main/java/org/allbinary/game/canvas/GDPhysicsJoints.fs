namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDPhysicsJoints =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPhysicsJoints.jclinitDone then
            GDPhysicsJoints.jclinitDone <- true
            GDPhysicsJoints.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new () =
        {  }
    
    static member enabled(value: string) : bool =
        (JString.equalsIgnoreCase("yes", value) || JString.equals("1", value)) || Boolean.parseBoolean(value)
    
    static member angle(degrees: float) : float32 =
        float32 (JMath.toRadians(degrees))
    
    static member axis(owner: Body, degrees: float) : Vec2 =
        let mutable angle : float = JMath.toRadians(degrees) - float (float (owner.getAngle()))
        Vec2.of_(float32 (JMath.cos(angle)), float32 (JMath.sin(angle)))
    
    static member position(action: GDInstruction, index: int, scale: float32) : Vec2 =
        Vec2.of_((float32 (action.n(index)) / scale), (float32 (action.n((index + 1))) / scale))
    
    static member create(type_: string, a: Body, b: Body, data: GDInstruction, scale: float32) : JointDef =
        let mutable first : Vec2 = GDPhysicsJoints.position(data, 2, scale)
        let mutable second : Vec2 = GDPhysicsJoints.position(data, 5, scale)
        let mutable localA : Vec2 = a.getLocalPoint(first)
        let mutable localB : Vec2 = b.getLocalPoint(second)
        let mutable result : JointDef = null
        if JString.equals("Physics2::AddDistanceJoint", type_) then
            let mutable distance : DistanceJointDef = (new DistanceJointDef())
            distance.initialize(a, b, first, second)
            if data.n(7) > float (0.0) then
                distance.length <- JR.d2i(float (float32 (data.n(7)) / scale))
            distance.frequencyHz <- float32 (JMath.max(0.0, data.n(8)))
            distance.dampingRatio <- (if JString.length(data.p(9)) = 0 then float32 (1) else float32 (JMath.max(0.0, data.n(9))))
            result <- distance
        elif JString.equals("Physics2::AddRevoluteJointBetweenTwoBodies", type_) then
            let mutable pivot : RevoluteJointDef = (new RevoluteJointDef())
            ignore (pivot.localAnchorA.set(localA))
            ignore (pivot.localAnchorB.set(localB))
            pivot.enableLimit <- GDPhysicsJoints.enabled(data.p(7))
            pivot.referenceAngle <- GDPhysicsJoints.angle(data.n(8))
            pivot.lowerAngle <- GDPhysicsJoints.angle(data.n(9))
            pivot.upperAngle <- GDPhysicsJoints.angle(data.n(10))
            pivot.enableMotor <- GDPhysicsJoints.enabled(data.p(11))
            pivot.motorSpeed <- GDPhysicsJoints.angle(data.n(12))
            pivot.maxMotorTorque <- float32 (JMath.max(0.0, data.n(13)))
            result <- pivot
        elif JString.equals("Physics2::AddPrismaticJoint", type_) then
            let mutable slider : PrismaticJointDef = (new PrismaticJointDef())
            ignore (slider.localAnchorA.set(localA))
            ignore (slider.localAnchorB.set(localB))
            ignore (slider.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7))))
            slider.referenceAngle <- GDPhysicsJoints.angle(data.n(8))
            slider.enableLimit <- GDPhysicsJoints.enabled(data.p(9))
            slider.lowerTranslation <- float32 (data.n(10)) / scale
            slider.upperTranslation <- float32 (data.n(11)) / scale
            slider.enableMotor <- GDPhysicsJoints.enabled(data.p(12))
            slider.motorSpeed <- float32 (data.n(13)) / scale
            slider.maxMotorForce <- float32 (JMath.max(0.0, data.n(14)))
            result <- slider
        elif JString.equals("Physics2::AddPulleyJoint", type_) then
            let mutable pulley : PulleyJointDef = (new PulleyJointDef())
            let mutable ratio : float32 = float32 (data.n(13))
            pulley.initialize(a, b, GDPhysicsJoints.position(data, 7, scale), GDPhysicsJoints.position(data, 9, scale), first, second, (if ratio > float32 (0.0f) then ratio else float32 (1)))
            if data.n(11) > float (0.0) then
                pulley.lengthA <- float32 (data.n(11)) / scale
            if data.n(12) > float (0.0) then
                pulley.lengthB <- float32 (data.n(12)) / scale
            result <- pulley
        elif JString.equals("Physics2::AddWheelJoint", type_) then
            let mutable wheel : WheelJointDef = (new WheelJointDef())
            ignore (wheel.localAnchorA.set(localA))
            ignore (wheel.localAnchorB.set(localB))
            ignore (wheel.localAxisA.set(GDPhysicsJoints.axis(a, data.n(7))))
            wheel.frequencyHz <- (if data.n(8) > float (0.0) then float32 (data.n(8)) else float32 (1))
            wheel.dampingRatio <- float32 (JMath.max(0.0, data.n(9)))
            wheel.enableMotor <- GDPhysicsJoints.enabled(data.p(10))
            wheel.motorSpeed <- GDPhysicsJoints.angle(data.n(11))
            wheel.maxMotorTorque <- float32 (JMath.max(0.0, data.n(12)))
            result <- wheel
        elif JString.equals("Physics2::AddWeldJoint", type_) then
            let mutable weld : WeldJointDef = (new WeldJointDef())
            ignore (weld.localAnchorA.set(localA))
            ignore (weld.localAnchorB.set(localB))
            weld.referenceAngle <- GDPhysicsJoints.angle(data.n(7))
            weld.frequencyHz <- (if data.n(8) > float (0.0) then float32 (data.n(8)) else float32 (1))
            weld.dampingRatio <- float32 (JMath.max(0.0, data.n(9)))
            result <- weld
        elif JString.equals("Physics2::AddRopeJoint", type_) then
            let mutable rope : RopeJointDef = (new RopeJointDef())
            ignore (rope.localAnchorA.set(localA))
            ignore (rope.localAnchorB.set(localB))
            rope.maxLength <- (if data.n(7) > float (0.0) then float32 (data.n(7)) / scale else second.sub(first).length())
            result <- rope
        elif JString.equals("Physics2::AddFrictionJoint", type_) then
            let mutable friction : FrictionJointDef = (new FrictionJointDef())
            ignore (friction.localAnchorA.set(localA))
            ignore (friction.localAnchorB.set(localB))
            friction.maxForce <- float32 (JMath.max(0.0, data.n(7)))
            friction.maxTorque <- float32 (JMath.max(0.0, data.n(8)))
            result <- friction
        else
            raise ((new JIllegalArgumentException(type_)))
        result.bodyA <- a
        result.bodyB <- b
        result.collideConnected <- GDPhysicsJoints.enabled(data.p((data.parameterCount() - 2)))
        result


