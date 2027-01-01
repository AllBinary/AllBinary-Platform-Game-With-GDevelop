namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDPhysicsJointSettings =
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDPhysicsJointSettings.jclinitDone then
            GDPhysicsJointSettings.jclinitDone <- true
            GDPhysicsJointSettings.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () =
        {  }
    
    static member axisAngle(axis: Vec2) : float =
        JMath.toDegrees(JMath.atan2(float (axis.y), float (axis.x)))
    
    static member id(joints: HashMap, joint: Joint) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        let jarr1 = JR.toArray(joints.keySet())
        let mutable ji1 = 0
        while jflow = 0 && (ji1 < jarr1.Length) do
            let mutable key : Integer = (box (jarr1.[ji1]) :?> Integer)
            ji1 <- ji1 + 1
            if (JR.same(joint, joints.get(key))) then
                jret <- key
                jflow <- 1
            if jflow = 200001 then jflow <- 0
        if jflow = 100001 then jflow <- 0
        if jflow = 0 then
            jret <- 0
            jflow <- 1
        jret
    
    static member read(joints: HashMap, joint: Joint, property: string, scale: float32, inverseDt: float32) : float =
        let mutable jflow = 0
        let mutable jret : float = Unchecked.defaultof<float>
        if (box (joint) :? DistanceJoint) then
            let mutable current : DistanceJoint = (box (joint) :?> DistanceJoint)
            if JString.equals("DistanceJointDampingRatio", property) then
                jret <- float (current.getDampingRatio())
                jflow <- 1
            if jflow = 0 then
                if JString.equals("DistanceJointFrequency", property) then
                    jret <- float (current.getFrequency())
                    jflow <- 1
                if jflow = 0 then
                    if JString.equals("DistanceJointLength", property) then
                        jret <- float (current.getLength() * scale)
                        jflow <- 1
                    if jflow = 0 then
                        jret <- 0.0
                        jflow <- 1
        if jflow = 0 then
            if (box (joint) :? RevoluteJoint) then
                let mutable current : RevoluteJoint = (box (joint) :?> RevoluteJoint)
                if JString.equals("RevoluteJointReferenceAngle", property) then
                    jret <- JMath.toDegrees(float (current.getReferenceAngle()))
                    jflow <- 1
                if jflow = 0 then
                    if JString.equals("RevoluteJointAngle", property) then
                        jret <- JMath.toDegrees(float (current.getJointAngle()))
                        jflow <- 1
                    if jflow = 0 then
                        if JString.equals("RevoluteJointSpeed", property) then
                            jret <- JMath.toDegrees(float (current.getJointSpeed()))
                            jflow <- 1
                        if jflow = 0 then
                            if JString.equals("RevoluteJointMinAngle", property) then
                                jret <- JMath.toDegrees(float (current.getLowerLimit()))
                                jflow <- 1
                            if jflow = 0 then
                                if JString.equals("RevoluteJointMaxAngle", property) then
                                    jret <- JMath.toDegrees(float (current.getUpperLimit()))
                                    jflow <- 1
                                if jflow = 0 then
                                    if JString.equals("RevoluteJointMaxMotorTorque", property) then
                                        jret <- float (current.getMaxMotorTorque())
                                        jflow <- 1
                                    if jflow = 0 then
                                        if JString.equals("RevoluteJointMotorTorque", property) then
                                            jret <- float (current.getMotorTorque(inverseDt))
                                            jflow <- 1
                                        if jflow = 0 then
                                            if JString.equals("RevoluteJointMotorSpeed", property) then
                                                jret <- JMath.toDegrees(float (current.getMotorSpeed()))
                                                jflow <- 1
                                            if jflow = 0 then
                                                if JString.equals("RevoluteJointMotorEnabled", property) then
                                                    jret <- float ((if current.isMotorEnabled() then 1 else 0))
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    if JString.equals("RevoluteJointLimitsEnabled", property) then
                                                        jret <- float ((if current.isLimitEnabled() then 1 else 0))
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        jret <- 0.0
                                                        jflow <- 1
            if jflow = 0 then
                if (box (joint) :? PrismaticJoint) then
                    let mutable current : PrismaticJoint = (box (joint) :?> PrismaticJoint)
                    if JString.equals("PrismaticJointAxisAngle", property) then
                        jret <- GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
                        jflow <- 1
                    if jflow = 0 then
                        if JString.equals("PrismaticJointSpeed", property) then
                            jret <- float (current.getJointSpeed() * scale)
                            jflow <- 1
                        if jflow = 0 then
                            if JString.equals("PrismaticJointTranslation", property) then
                                jret <- float (current.getJointTranslation() * scale)
                                jflow <- 1
                            if jflow = 0 then
                                if JString.equals("PrismaticJointReferenceAngle", property) then
                                    jret <- JMath.toDegrees(float (current.getReferenceAngle()))
                                    jflow <- 1
                                if jflow = 0 then
                                    if JString.equals("PrismaticJointMinTranslation", property) then
                                        jret <- float (current.getLowerLimit() * scale)
                                        jflow <- 1
                                    if jflow = 0 then
                                        if JString.equals("PrismaticJointMaxTranslation", property) then
                                            jret <- float (current.getUpperLimit() * scale)
                                            jflow <- 1
                                        if jflow = 0 then
                                            if JString.equals("PrismaticJointMotorForce", property) then
                                                jret <- float (current.getMotorForce(inverseDt))
                                                jflow <- 1
                                            if jflow = 0 then
                                                if JString.equals("PrismaticJointMotorSpeed", property) then
                                                    jret <- float (current.getMotorSpeed() * scale)
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    if JString.equals("PrismaticJointMaxMotorForce", property) then
                                                        jret <- float (current.getMaxMotorForce())
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        if JString.equals("PrismaticJointMotorEnabled", property) then
                                                            jret <- float ((if current.isMotorEnabled() then 1 else 0))
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            if JString.equals("PrismaticJointLimitsEnabled", property) then
                                                                jret <- float ((if current.isLimitEnabled() then 1 else 0))
                                                                jflow <- 1
                                                            if jflow = 0 then
                                                                jret <- 0.0
                                                                jflow <- 1
                if jflow = 0 then
                    if (box (joint) :? PulleyJoint) then
                        let mutable current : PulleyJoint = (box (joint) :?> PulleyJoint)
                        if JString.equals("PulleyJointFirstLength", property) then
                            jret <- float (current.getLengthA() * scale)
                            jflow <- 1
                        if jflow = 0 then
                            if JString.equals("PulleyJointSecondLength", property) then
                                jret <- float (current.getLengthB() * scale)
                                jflow <- 1
                            if jflow = 0 then
                                if JString.equals("PulleyJointFirstGroundAnchorX", property) then
                                    jret <- float32 (current.getGroundAnchorA().x) * scale
                                    jflow <- 1
                                if jflow = 0 then
                                    if JString.equals("PulleyJointFirstGroundAnchorY", property) then
                                        jret <- float32 (current.getGroundAnchorA().y) * scale
                                        jflow <- 1
                                    if jflow = 0 then
                                        if JString.equals("PulleyJointSecondGroundAnchorX", property) then
                                            jret <- float32 (current.getGroundAnchorB().x) * scale
                                            jflow <- 1
                                        if jflow = 0 then
                                            if JString.equals("PulleyJointSecondGroundAnchorY", property) then
                                                jret <- float32 (current.getGroundAnchorB().y) * scale
                                                jflow <- 1
                                            if jflow = 0 then
                                                if JString.equals("PulleyJointRatio", property) then
                                                    jret <- float (current.getRatio())
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    jret <- 0.0
                                                    jflow <- 1
                    if jflow = 0 then
                        if (box (joint) :? GearJoint) then
                            let mutable current : GearJoint = (box (joint) :?> GearJoint)
                            if JString.equals("GearJointRatio", property) then
                                jret <- float (current.getRatio())
                                jflow <- 1
                            if jflow = 0 then
                                if JString.equals("GearJointFirstJoint", property) then
                                    jret <- GDPhysicsJointSettings.id(joints, current.getJoint1())
                                    jflow <- 1
                                if jflow = 0 then
                                    if JString.equals("GearJointSecondJoint", property) then
                                        jret <- GDPhysicsJointSettings.id(joints, current.getJoint2())
                                        jflow <- 1
                                    if jflow = 0 then
                                        jret <- 0.0
                                        jflow <- 1
                        if jflow = 0 then
                            if (box (joint) :? MouseJoint) then
                                let mutable current : MouseJoint = (box (joint) :?> MouseJoint)
                                if JString.equals("MouseJointTargetX", property) then
                                    jret <- float32 (current.getTarget().x) * scale
                                    jflow <- 1
                                if jflow = 0 then
                                    if JString.equals("MouseJointTargetY", property) then
                                        jret <- float32 (current.getTarget().y) * scale
                                        jflow <- 1
                                    if jflow = 0 then
                                        if JString.equals("MouseJointMaxForce", property) then
                                            jret <- float (current.getMaxForce())
                                            jflow <- 1
                                        if jflow = 0 then
                                            if JString.equals("MouseJointFrequency", property) then
                                                jret <- float (current.getFrequency())
                                                jflow <- 1
                                            if jflow = 0 then
                                                if JString.equals("MouseJointDampingRatio", property) then
                                                    jret <- float (current.getDampingRatio())
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    jret <- 0.0
                                                    jflow <- 1
                            if jflow = 0 then
                                if (box (joint) :? WheelJoint) then
                                    let mutable current : WheelJoint = (box (joint) :?> WheelJoint)
                                    if JString.equals("WheelJointAxisAngle", property) then
                                        jret <- GDPhysicsJointSettings.axisAngle(current.getLocalAxisA())
                                        jflow <- 1
                                    if jflow = 0 then
                                        if JString.equals("WheelJointTranslation", property) then
                                            jret <- float (current.getJointTranslation() * scale)
                                            jflow <- 1
                                        if jflow = 0 then
                                            if JString.equals("WheelJointSpeed", property) then
                                                jret <- JMath.toDegrees(float (current.getJointSpeed()))
                                                jflow <- 1
                                            if jflow = 0 then
                                                if JString.equals("WheelJointMaxMotorTorque", property) then
                                                    jret <- float (current.getMaxMotorTorque())
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    if JString.equals("WheelJointMotorTorque", property) then
                                                        jret <- float (current.getMotorTorque(inverseDt))
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        if JString.equals("WheelJointMotorSpeed", property) then
                                                            jret <- JMath.toDegrees(float (current.getMotorSpeed()))
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            if JString.equals("WheelJointFrequency", property) then
                                                                jret <- float (current.getSpringFrequencyHz())
                                                                jflow <- 1
                                                            if jflow = 0 then
                                                                if JString.equals("WheelJointDampingRatio", property) then
                                                                    jret <- float (current.getSpringDampingRatio())
                                                                    jflow <- 1
                                                                if jflow = 0 then
                                                                    if JString.equals("WheelJointMotorEnabled", property) then
                                                                        jret <- float ((if current.isMotorEnabled() then 1 else 0))
                                                                        jflow <- 1
                                                                    if jflow = 0 then
                                                                        jret <- 0.0
                                                                        jflow <- 1
                                if jflow = 0 then
                                    if (box (joint) :? FrictionJoint) then
                                        let mutable current : FrictionJoint = (box (joint) :?> FrictionJoint)
                                        if JString.equals("FrictionJointMaxForce", property) then
                                            jret <- float (current.getMaxForce())
                                            jflow <- 1
                                        if jflow = 0 then
                                            if JString.equals("FrictionJointMaxTorque", property) then
                                                jret <- float (current.getMaxTorque())
                                                jflow <- 1
                                            if jflow = 0 then
                                                jret <- 0.0
                                                jflow <- 1
                                    if jflow = 0 then
                                        if (box (joint) :? RopeJoint) then
                                            let mutable current : RopeJoint = (box (joint) :?> RopeJoint)
                                            if JString.equals("RopeJointMaxLength", property) then
                                                jret <- float (current.getMaxLength() * scale)
                                                jflow <- 1
                                            if jflow = 0 then
                                                jret <- 0.0
                                                jflow <- 1
                                        if jflow = 0 then
                                            if (box (joint) :? WeldJoint) then
                                                let mutable current : WeldJoint = (box (joint) :?> WeldJoint)
                                                if JString.equals("WeldJointReferenceAngle", property) then
                                                    jret <- JMath.toDegrees(float (current.getReferenceAngle()))
                                                    jflow <- 1
                                                if jflow = 0 then
                                                    if JString.equals("WeldJointFrequency", property) then
                                                        jret <- float (current.getFrequency())
                                                        jflow <- 1
                                                    if jflow = 0 then
                                                        if JString.equals("WeldJointDampingRatio", property) then
                                                            jret <- float (current.getDampingRatio())
                                                            jflow <- 1
                                                        if jflow = 0 then
                                                            jret <- 0.0
                                                            jflow <- 1
                                            if jflow = 0 then
                                                jret <- 0.0
                                                jflow <- 1
        jret
    
    static member update(joint: Joint, property: string, value: float, scale: float32) : unit =
        let mutable jflow = 0
        if Double.isNaN_jstatic(value) || Double.isInfinite_jstatic(value) then
            jflow <- 1
        if jflow = 0 then
            let mutable v : float32 = float32 (value)
            if (box (joint) :? DistanceJoint) then
                let mutable target : DistanceJoint = (box (joint) :?> DistanceJoint)
                if JString.equals(property, "DistanceJointLength") && (v > float32 (0.0f)) then
                    target.setLength((v / scale))
                elif JString.equals(property, "DistanceJointFrequency") && (v >= float32 (0.0f)) then
                    target.setFrequency(v)
                elif JString.equals(property, "DistanceJointDampingRatio") && (v >= float32 (0.0f)) then
                    target.setDampingRatio(v)
            elif (box (joint) :? RevoluteJoint) then
                let mutable target : RevoluteJoint = (box (joint) :?> RevoluteJoint)
                if JString.equals(property, "RevoluteJointMaxMotorTorque") && (v >= float32 (0.0f)) then
                    target.setMaxMotorTorque(v)
                elif JString.equals(property, "RevoluteJointMotorSpeed") then
                    target.setMotorSpeed(float32 (JMath.toRadians(value)))
            elif (box (joint) :? PrismaticJoint) then
                let mutable target : PrismaticJoint = (box (joint) :?> PrismaticJoint)
                if JString.equals(property, "PrismaticJointMaxMotorForce") && (v >= float32 (0.0f)) then
                    target.setMaxMotorForce(v)
                elif JString.equals(property, "PrismaticJointMotorSpeed") then
                    target.setMotorSpeed((v / scale))
            elif (box (joint) :? MouseJoint) then
                let mutable target : MouseJoint = (box (joint) :?> MouseJoint)
                if JString.equals(property, "MouseJointFrequency") && (v >= float32 (0.0f)) then
                    target.setFrequency(v)
                elif JString.equals(property, "MouseJointDampingRatio") && (v >= float32 (0.0f)) then
                    target.setDampingRatio(v)
                elif JString.equals(property, "MouseJointMaxForce") && (v >= float32 (0.0f)) then
                    target.setMaxForce(v)
            elif (box (joint) :? WheelJoint) then
                let mutable target : WheelJoint = (box (joint) :?> WheelJoint)
                if JString.equals(property, "WheelJointFrequency") && (v >= float32 (0.0f)) then
                    target.setSpringFrequencyHz(v)
                elif JString.equals(property, "WheelJointDampingRatio") && (v >= float32 (0.0f)) then
                    target.setSpringDampingRatio(v)
                elif JString.equals(property, "WheelJointMaxMotorTorque") && (v >= float32 (0.0f)) then
                    target.setMaxMotorTorque(v)
                elif JString.equals(property, "WheelJointMotorSpeed") then
                    target.setMotorSpeed(float32 (JMath.toRadians(value)))
            elif (box (joint) :? WeldJoint) then
                let mutable target : WeldJoint = (box (joint) :?> WeldJoint)
                if JString.equals(property, "WeldJointFrequency") && (v >= float32 (0.0f)) then
                    target.setFrequency(v)
                elif JString.equals(property, "WeldJointDampingRatio") && (v >= float32 (0.0f)) then
                    target.setDampingRatio(v)
            elif (box (joint) :? FrictionJoint) then
                let mutable target : FrictionJoint = (box (joint) :?> FrictionJoint)
                if JString.equals(property, "FrictionJointMaxTorque") && (v >= float32 (0.0f)) then
                    target.setMaxTorque(v)
                elif JString.equals(property, "FrictionJointMaxForce") && (v >= float32 (0.0f)) then
                    target.setMaxForce(v)
            elif ((box (joint) :? GearJoint)) && JString.equals(property, "GearJointRatio") then
                ((box (joint) :?> GearJoint)).setRatio(v)
            elif (((box (joint) :? RopeJoint)) && JString.equals(property, "RopeJointMaxLength")) && (v > float32 (0.0f)) then
                ((box (joint) :?> RopeJoint)).setMaxLength((v / scale))


